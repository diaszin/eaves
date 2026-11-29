import { describe, expect, it, vi } from 'vitest';
import { MailService } from './mail.service.js';

describe('MailService.sendAppointmentEmail', () => {
  const data = {
    appointmentId: 9,
    recipientName: 'Fulano',
    counterpartName: 'Ciclano',
    initialDate: new Date('2030-01-10T14:00:00Z'),
    endDate: new Date('2030-01-10T14:50:00Z'),
    notes: 'Primeira sessão',
  };

  function setup() {
    const mailer = { send: vi.fn().mockResolvedValue({}) };
    const templates = {
      renderAppointmentEmail: vi.fn().mockResolvedValue('<html/>'),
    };
    const service = new MailService(mailer as never, templates as never);
    return { service, mailer, templates };
  }

  it('paciente: mensagem de consulta, sem observações, com .ics', async () => {
    const { service, mailer, templates } = setup();

    await service.sendAppointmentEmail('p@x.com', { ...data, role: 'patient' });

    const tpl = templates.renderAppointmentEmail.mock.calls[0][0];
    expect(tpl.counterpartLabel).toBe('Profissional');
    expect(tpl.notes).toBeNull();
    expect(tpl.startTime).toBe('11:00');
    const mail = mailer.send.mock.calls[0][0];
    expect(mail.subject).toBe('Consulta agendada');
    const ics = mail.attachments[0];
    expect(ics.filename).toBe('agendamento.ics');
    expect(ics.contentType).toBe('text/calendar');
    expect(ics.content).toContain('BEGIN:VEVENT');
    expect(ics.content).toContain('SUMMARY:Consulta com Ciclano');
  });

  it('profissional: mensagem de atendimento, com observações', async () => {
    const { service, mailer, templates } = setup();

    await service.sendAppointmentEmail('pro@x.com', {
      ...data,
      role: 'professional',
    });

    const tpl = templates.renderAppointmentEmail.mock.calls[0][0];
    expect(tpl.counterpartLabel).toBe('Paciente');
    expect(tpl.notes).toBe('Primeira sessão');
    const mail = mailer.send.mock.calls[0][0];
    expect(mail.subject).toBe('Novo atendimento agendado');
    expect(mail.attachments[0].content).toContain(
      'SUMMARY:Atendimento: Ciclano',
    );
  });
});
