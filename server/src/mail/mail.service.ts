import { Injectable } from '@nestjs/common';
import { Mailer, type MailSendResult } from '@nestjs/mail';
import ical, { ICalCalendarMethod } from 'ical-generator';
import { TemplateService } from '../template/template.service.js';

@Injectable()
export class MailService {
  constructor(
    private readonly mailer: Mailer,
    private readonly templateService: TemplateService,
  ) {}

  async sendWelcomeEmail(to: string, name: string): Promise<MailSendResult> {
    const html = await this.templateService.renderWelcomeEmail({ name });

    return this.mailer.send({
      to,
      html,
      subject: 'Cadastro concluído',
    });
  }

  async sendPasswordResetEmail(
    to: string,
    url: string,
  ): Promise<MailSendResult> {
    const html = await this.templateService.renderResetPasswordEmail({ url });

    return this.mailer.send({
      to,
      html,
      subject: 'Redefinição de senha',
    });
  }

  /**
   * Envia o e-mail de confirmação de agendamento com o convite .ics anexo.
   * A mensagem muda conforme o papel do destinatário (paciente ou profissional).
   */
  async sendAppointmentEmail(
    to: string,
    data: {
      appointmentId: number;
      role: 'patient' | 'professional';
      recipientName: string;
      counterpartName: string;
      initialDate: Date;
      endDate: Date;
      notes?: string | null;
    },
  ): Promise<MailSendResult> {
    const isPatient = data.role === 'patient';
    const timeZone = 'America/Bahia';
    const date = new Intl.DateTimeFormat('pt-BR', {
      timeZone,
      dateStyle: 'full',
    }).format(data.initialDate);
    const time = (d: Date) =>
      new Intl.DateTimeFormat('pt-BR', {
        timeZone,
        hour: '2-digit',
        minute: '2-digit',
      }).format(d);

    const html = await this.templateService.renderAppointmentEmail({
      title: isPatient
        ? 'Sua consulta foi agendada'
        : 'Novo atendimento agendado',
      recipientName: data.recipientName,
      intro: isPatient
        ? 'Sua consulta foi agendada com sucesso. Confira os detalhes abaixo.'
        : 'Um novo atendimento foi agendado na sua agenda. Confira os detalhes abaixo.',
      date,
      startTime: time(data.initialDate),
      endTime: time(data.endDate),
      counterpartLabel: isPatient ? 'Profissional' : 'Paciente',
      counterpartName: data.counterpartName,
      notes: isPatient ? null : data.notes,
      closing: isPatient
        ? 'Chegue com alguns minutos de antecedência. Caso não possa comparecer, cancele pelo aplicativo.'
        : 'Revise o histórico do paciente e prepare-se para a sessão.',
    });

    const calendar = ical({
      name: 'Eaves',
      method: ICalCalendarMethod.PUBLISH,
      prodId: { company: 'Eaves', product: 'Agendamentos', language: 'PT' },
    });
    calendar.createEvent({
      id: `appointment-${data.appointmentId}@eaves`,
      start: data.initialDate,
      end: data.endDate,
      summary: isPatient
        ? `Consulta com ${data.counterpartName}`
        : `Atendimento: ${data.counterpartName}`,
      description: isPatient
        ? 'Consulta agendada pelo Eaves.'
        : `Atendimento agendado pelo Eaves.${
            data.notes ? `\n\nObservações: ${data.notes}` : ''
          }`,

      attendees: [
        {
          name: data.recipientName,
          email: to,
          rsvp: false,
        },
      ],
    });

    return this.mailer.send({
      to,
      html,
      subject: isPatient ? 'Consulta agendada' : 'Novo atendimento agendado',
      attachments: [
        {
          filename: 'agendamento.ics',
          content: calendar.toString(),
          contentType: 'text/calendar; charset=utf-8; method=PUBLISH',
        },
      ],
    });
  }
}
