import {
  BadRequestException,
  ForbiddenException,
  NotFoundException,
} from '@nestjs/common';
import { beforeEach, describe, expect, it, vi } from 'vitest';
import { AppointmentsService } from './appointments.service.js';
import { Role } from '../auth/entities/user.entity.js';
import { AppointmentStatus } from './entities/appointment.entity.js';

function setup(rawRows: { month: string; count: string }[] = []) {
  const qb = {
    select: vi.fn().mockReturnThis(),
    addSelect: vi.fn().mockReturnThis(),
    where: vi.fn().mockReturnThis(),
    andWhere: vi.fn().mockReturnThis(),
    groupBy: vi.fn().mockReturnThis(),
    getRawMany: vi.fn().mockResolvedValue(rawRows),
  };
  const repository = { createQueryBuilder: vi.fn().mockReturnValue(qb) };
  const authService = { findUser: vi.fn() };
  const service = new AppointmentsService(
    repository as never,
    authService as never,
    {} as never,
    {} as never,
    {} as never,
  );
  return { service, qb, repository, authService };
}

describe('AppointmentsService.countByMonthForProfessional', () => {
  const now = new Date('2026-11-18T15:00:00Z');
  let ctx: ReturnType<typeof setup>;

  beforeEach(() => {
    ctx = setup([
      { month: '2026-07', count: '3' },
      { month: '2026-11', count: '4' },
    ]);
    ctx.authService.findUser.mockResolvedValue({ id: 5, role: Role.TRAINEE });
  });

  it('retorna 6 meses em ordem crescente, preenchendo meses vazios com 0', async () => {
    const result = await ctx.service.countByMonthForProfessional(5, now);

    expect(result).toEqual([
      { month: '2026-06', count: 0 },
      { month: '2026-07', count: 3 },
      { month: '2026-08', count: 0 },
      { month: '2026-09', count: 0 },
      { month: '2026-10', count: 0 },
      { month: '2026-11', count: 4 },
    ]);
  });

  it('atravessa a virada de ano', async () => {
    const result = await ctx.service.countByMonthForProfessional(
      5,
      new Date('2027-02-10T12:00:00Z'),
    );

    expect(result.map((r) => r.month)).toEqual([
      '2026-09',
      '2026-10',
      '2026-11',
      '2026-12',
      '2027-01',
      '2027-02',
    ]);
  });

  it('usa o mês de America/Bahia na virada de mês (01/12 01:00 UTC ainda é novembro)', async () => {
    const result = await ctx.service.countByMonthForProfessional(
      5,
      new Date('2026-12-01T01:00:00Z'),
    );

    expect(result.at(-1)?.month).toBe('2026-11');
  });

  it('filtra pelo profissional e pela janela de datas em America/Bahia', async () => {
    await ctx.service.countByMonthForProfessional(5, now);

    expect(ctx.qb.select.mock.calls[0][0]).toContain('America/Bahia');
    expect(ctx.qb.where).toHaveBeenCalledWith('a."professionalId" = :id', {
      id: 5,
    });
    const params = ctx.qb.andWhere.mock.calls.map((c) => c[1]).flat();
    expect(params).toContainEqual({ start: '2026-06-01T00:00:00-03:00' });
    expect(params).toContainEqual({ end: '2026-12-01T00:00:00-03:00' });
  });

  it('não expõe nada além de month e count', async () => {
    const result = await ctx.service.countByMonthForProfessional(5, now);

    for (const item of result) {
      expect(Object.keys(item).sort()).toEqual(['count', 'month']);
    }
  });

  it('lança NotFoundException se o usuário não existe', async () => {
    ctx.authService.findUser.mockResolvedValue(null);

    await expect(
      ctx.service.countByMonthForProfessional(99, now),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(ctx.repository.createQueryBuilder).not.toHaveBeenCalled();
  });

  it('lança NotFoundException se o usuário não é estagiário', async () => {
    ctx.authService.findUser.mockResolvedValue({ id: 7, role: Role.PROFESSOR });

    await expect(
      ctx.service.countByMonthForProfessional(7, now),
    ).rejects.toBeInstanceOf(NotFoundException);
  });
});

describe('AppointmentsService.findAll / findAllUnlimited', () => {
  function setupFind() {
    const repository = {
      find: vi.fn().mockResolvedValue([]),
      createQueryBuilder: vi.fn(),
    };
    const service = new AppointmentsService(
      repository as never,
      {} as never,
      {} as never,
      {} as never,
      {} as never,
    );
    return { service, repository };
  }

  it('findAll mantém o limite de 5 itens', async () => {
    const { service, repository } = setupFind();

    await service.findAll({ id: 1, role: Role.COORDINATOR } as never);

    expect(repository.find).toHaveBeenCalledWith(
      expect.objectContaining({ take: 5 }),
    );
  });

  it('o select inclui o status do agendamento', async () => {
    const { service, repository } = setupFind();

    await service.findAllUnlimited({ id: 1, role: Role.COORDINATOR } as never);

    expect(repository.find.mock.calls[0][0].select).toMatchObject({
      status: true,
    });
  });

  it('findAllUnlimited não aplica limite e mantém a ordenação', async () => {
    const { service, repository } = setupFind();

    await service.findAllUnlimited({ id: 1, role: Role.COORDINATOR } as never);

    const options = repository.find.mock.calls[0][0];
    expect(options).not.toHaveProperty('take');
    expect(options.order).toEqual({ initialDate: 'DESC' });
    expect(options).not.toHaveProperty('where');
  });

  it('paciente só consulta os próprios agendamentos', async () => {
    const { service, repository } = setupFind();

    await service.findAllUnlimited({ id: 9, role: Role.PATIENT } as never);

    expect(repository.find.mock.calls[0][0].where).toEqual({
      patient: { id: 9 },
    });
  });
});

describe('AppointmentsService.findPatientSummaries', () => {
  function createQueryBuilder() {
    return {
      select: vi.fn().mockReturnThis(),
      addSelect: vi.fn().mockReturnThis(),
      groupBy: vi.fn().mockReturnThis(),
      addGroupBy: vi.fn().mockReturnThis(),
      orderBy: vi.fn().mockReturnThis(),
      addOrderBy: vi.fn().mockReturnThis(),
      offset: vi.fn().mockReturnThis(),
      limit: vi.fn().mockReturnThis(),
      getRawOne: vi.fn().mockResolvedValue({ total: '21' }),
      getRawMany: vi.fn().mockResolvedValue([
        {
          patientId: '4',
          email: 'patient@example.com',
          fullname: 'Paciente Teste',
          appointmentCount: '8',
          lastAppointmentAt: '2026-12-01T10:00:00.000Z',
        },
      ]),
    };
  }

  it('paginates grouped patients and preserves whole-patient counts', async () => {
    const countQb = createQueryBuilder();
    const pageQb = createQueryBuilder();
    const qb = {
      innerJoin: vi.fn().mockReturnThis(),
      leftJoin: vi.fn().mockReturnThis(),
      andWhere: vi.fn().mockReturnThis(),
      clone: vi.fn().mockReturnValueOnce(countQb).mockReturnValueOnce(pageQb),
    };
    const repository = { createQueryBuilder: vi.fn().mockReturnValue(qb) };
    const service = new AppointmentsService(
      repository as never,
      {} as never,
      {} as never,
      {} as never,
      {} as never,
    );

    const result = await service.findPatientSummaries(
      { id: 1, role: Role.COORDINATOR } as never,
      { page: 2, pageSize: 20, search: 'Paciente' },
    );

    expect(qb.andWhere).toHaveBeenCalledWith(
      '(patient.email ILIKE :search OR profile.fullname ILIKE :search)',
      { search: '%Paciente%' },
    );
    expect(pageQb.offset).toHaveBeenCalledWith(20);
    expect(pageQb.limit).toHaveBeenCalledWith(20);
    expect(result).toEqual({
      data: [
        {
          patientId: 4,
          email: 'patient@example.com',
          displayName: 'Paciente Teste',
          appointmentCount: 8,
          lastAppointmentAt: '2026-12-01T10:00:00.000Z',
        },
      ],
      meta: { page: 2, pageSize: 20, total: 21, totalPages: 2 },
    });
  });

  it('restricts patient users to their own summary', async () => {
    const countQb = createQueryBuilder();
    const pageQb = createQueryBuilder();
    const qb = {
      innerJoin: vi.fn().mockReturnThis(),
      leftJoin: vi.fn().mockReturnThis(),
      andWhere: vi.fn().mockReturnThis(),
      clone: vi.fn().mockReturnValueOnce(countQb).mockReturnValueOnce(pageQb),
    };
    const service = new AppointmentsService(
      { createQueryBuilder: vi.fn().mockReturnValue(qb) } as never,
      {} as never,
      {} as never,
      {} as never,
      {} as never,
    );

    await service.findPatientSummaries({ id: 7, role: Role.PATIENT } as never, {
      page: 1,
      pageSize: 20,
    });

    expect(qb.andWhere).toHaveBeenCalledWith('patient.id = :patientId', {
      patientId: 7,
    });
  });
});

describe('AppointmentsService.cancel', () => {
  const HOUR = 3_600_000;

  function setupCancel(
    appointment: Record<string, unknown> | null,
    affected = 1,
  ) {
    const repository = {
      findOne: vi.fn().mockResolvedValue(appointment),
      update: vi.fn().mockResolvedValue({ affected }),
    };
    const service = new AppointmentsService(
      repository as never,
      {} as never,
      {} as never,
      {} as never,
      {} as never,
    );
    return { service, repository };
  }

  const future = () => ({
    id: 3,
    status: AppointmentStatus.SCHEDULED,
    endDate: new Date(Date.now() + HOUR),
    patient: { id: 20 },
  });

  it('cancela um agendamento ativo e futuro (coordenador)', async () => {
    const { service, repository } = setupCancel(future());

    const result = await service.cancel(
      { id: 1, role: Role.COORDINATOR } as never,
      3,
    );

    expect(result).toEqual({ id: 3, status: AppointmentStatus.CANCELLED });
    expect(repository.update).toHaveBeenCalledWith(
      { id: 3, status: AppointmentStatus.SCHEDULED },
      { status: AppointmentStatus.CANCELLED },
    );
  });

  it('permite o paciente cancelar o próprio agendamento', async () => {
    const { service } = setupCancel(future());

    const result = await service.cancel(
      { id: 20, role: Role.PATIENT } as never,
      3,
    );

    expect(result.status).toBe(AppointmentStatus.CANCELLED);
  });

  it('recusa o paciente cancelar agendamento de outro paciente', async () => {
    const { service, repository } = setupCancel(future());

    await expect(
      service.cancel({ id: 99, role: Role.PATIENT } as never, 3),
    ).rejects.toBeInstanceOf(ForbiddenException);
    expect(repository.update).not.toHaveBeenCalled();
  });

  it('404 para agendamento inexistente', async () => {
    const { service, repository } = setupCancel(null);

    await expect(
      service.cancel({ id: 1, role: Role.COORDINATOR } as never, 3),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(repository.update).not.toHaveBeenCalled();
  });

  it('400 quando já está cancelado', async () => {
    const { service, repository } = setupCancel({
      ...future(),
      status: AppointmentStatus.CANCELLED,
    });

    await expect(
      service.cancel({ id: 1, role: Role.LOBBY } as never, 3),
    ).rejects.toThrow('O agendamento já está cancelado');
    expect(repository.update).not.toHaveBeenCalled();
  });

  it('400 quando o agendamento já terminou', async () => {
    const { service, repository } = setupCancel({
      ...future(),
      endDate: new Date(Date.now() - HOUR),
    });

    await expect(
      service.cancel({ id: 1, role: Role.COORDINATOR } as never, 3),
    ).rejects.toBeInstanceOf(BadRequestException);
    expect(repository.update).not.toHaveBeenCalled();
  });

  it('responde "já cancelado" quando outro usuário cancelou antes (corrida)', async () => {
    const { service } = setupCancel(future(), 0);

    await expect(
      service.cancel({ id: 1, role: Role.COORDINATOR } as never, 3),
    ).rejects.toThrow('O agendamento já está cancelado');
  });
});

describe('AppointmentsService.create (disponibilidade)', () => {
  function setupCreate(available = true) {
    const lockQuery = {
      setLock: vi.fn().mockReturnThis(),
      where: vi.fn().mockReturnThis(),
      getOne: vi.fn().mockResolvedValue({ id: 7 }),
    };
    const save = vi.fn((value) => Promise.resolve({ id: 9, ...value }));
    const manager = {
      getRepository: vi
        .fn()
        .mockReturnValueOnce({
          createQueryBuilder: vi.fn().mockReturnValue(lockQuery),
        })
        .mockReturnValueOnce({ save }),
    };
    const repository = {
      findOne: vi.fn().mockResolvedValue(null),
      create: vi.fn((value) => value),
      manager: {
        transaction: vi.fn((callback) => callback(manager)),
      },
    };
    const authService = {
      findByEmail: vi.fn().mockResolvedValue({ id: 20 }),
      findUser: vi.fn().mockResolvedValue({ id: 7 }),
    };
    const settings = {
      getSessionDurationInMinutes: vi.fn().mockResolvedValue(50),
    };
    const mailService = {
      sendAppointmentEmail: vi.fn().mockResolvedValue({}),
    };
    const schedulesService = {
      hasAvailableSlot: vi.fn().mockResolvedValue(available),
    };
    const service = new AppointmentsService(
      repository as never,
      authService as never,
      settings as never,
      mailService as never,
      schedulesService as never,
    );
    return {
      service,
      repository,
      mailService,
      schedulesService,
      manager,
      lockQuery,
      save,
    };
  }

  const dto = {
    initialDate: '2030-01-10T14:00:00.000Z',
    patientEmail: 'p@example.com',
    professionalId: 7,
    createdBy: { id: 1 } as never,
  };

  it('serializa reservas do mesmo profissional antes de validar vagas', async () => {
    const { service, schedulesService, manager, lockQuery } = setupCreate();

    await service.create(dto);

    expect(lockQuery.setLock).toHaveBeenCalledWith('pessimistic_write');
    expect(schedulesService.hasAvailableSlot).toHaveBeenCalledWith(
      7,
      new Date(dto.initialDate),
      new Date('2030-01-10T14:50:00.000Z'),
      manager,
    );
  });

  it('salva quando a escala ainda tem capacidade', async () => {
    const { service, save } = setupCreate();

    await service.create(dto);

    expect(save).toHaveBeenCalledTimes(1);
  });

  it('recusa uma criação quando o horário está cheio ou fora da escala', async () => {
    const { service, save } = setupCreate(false);

    await expect(service.create(dto)).rejects.toThrow(
      'O horário selecionado não está mais disponível',
    );
    expect(save).not.toHaveBeenCalled();
  });

  it('envia e-mail com .ics ao paciente e ao profissional, cada um com seu papel', async () => {
    const { service, repository, mailService } = setupCreate();
    const stored = {
      id: 9,
      initialDate: new Date('2030-01-10T14:00:00Z'),
      endDate: new Date('2030-01-10T14:50:00Z'),
      notes: 'obs',
      patient: { email: 'p@example.com', profile: { fullname: 'Paula' } },
      professional: { email: 'pro@example.com', profile: { fullname: 'Caio' } },
    };
    repository.findOne.mockResolvedValue(stored);

    await service.create(dto);

    expect(mailService.sendAppointmentEmail).toHaveBeenCalledTimes(2);
    expect(mailService.sendAppointmentEmail).toHaveBeenCalledWith(
      'p@example.com',
      expect.objectContaining({
        role: 'patient',
        recipientName: 'Paula',
        counterpartName: 'Caio',
      }),
    );
    expect(mailService.sendAppointmentEmail).toHaveBeenCalledWith(
      'pro@example.com',
      expect.objectContaining({
        role: 'professional',
        recipientName: 'Caio',
        counterpartName: 'Paula',
      }),
    );
  });

  it('não falha o agendamento quando o envio de e-mail falha', async () => {
    const { service, repository, mailService } = setupCreate();
    repository.findOne.mockResolvedValue({
      id: 9,
      initialDate: new Date(),
      endDate: new Date(),
      notes: null,
      patient: { email: 'a@a.com', profile: { fullname: 'A' } },
      professional: { email: 'b@b.com', profile: { fullname: 'B' } },
    });
    mailService.sendAppointmentEmail.mockRejectedValue(new Error('smtp'));

    await expect(service.create(dto)).resolves.toBeDefined();
  });
});
