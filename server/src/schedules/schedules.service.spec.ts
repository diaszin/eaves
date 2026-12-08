import { describe, expect, it, vi } from 'vitest';
import { AppointmentStatus } from '../appointments/entities/appointment.entity.js';
import { SchedulesService } from './schedules.service.js';

function setup(
  appointments: { initialDate: Date; endDate: Date }[] = [],
  maxCapacity = 1,
) {
  const scheduleRepository = {
    find: vi.fn().mockResolvedValue([
      {
        startDate: '2030-01-01',
        endDate: null,
        shifts: [
          {
            id: 1,
            dayOfWeek: 4,
            customDate: null,
            startTime: '08:00',
            endTime: '10:00',
            maxCapacity,
          },
        ],
      },
    ]),
  };
  const appointmentRepository = {
    find: vi.fn().mockResolvedValue(appointments),
  };
  const settingsService = {
    getSessionDurationInMinutes: vi.fn().mockResolvedValue(50),
  };
  const service = new SchedulesService(
    scheduleRepository as never,
    {} as never,
    {} as never,
    settingsService as never,
    appointmentRepository as never,
  );

  return { service, scheduleRepository, appointmentRepository };
}

describe('SchedulesService.getSlotsByUserAndDate', () => {
  it('omits slots at capacity and counts scheduled appointments by overlap', async () => {
    const { service, appointmentRepository } = setup([
      {
        initialDate: new Date('2030-01-10T11:00:00.000Z'),
        endDate: new Date('2030-01-10T11:50:00.000Z'),
      },
    ]);

    const slots = await service.getSlotsByUserAndDate(
      7,
      '2030-01-10T03:00:00.000Z',
    );

    expect(slots.map(({ startTime, endTime }) => [startTime, endTime])).toEqual(
      [['08:50', '09:40']],
    );
    expect(appointmentRepository.find).toHaveBeenCalledWith(
      expect.objectContaining({
        where: expect.objectContaining({
          professional: { id: 7 },
          status: AppointmentStatus.SCHEDULED,
          initialDate: expect.anything(),
          endDate: expect.anything(),
        }),
      }),
    );
  });

  it('applies maxCapacity instead of treating every overlap as a full slot', async () => {
    const { service } = setup(
      [
        {
          initialDate: new Date('2030-01-10T11:00:00.000Z'),
          endDate: new Date('2030-01-10T11:50:00.000Z'),
        },
      ],
      2,
    );

    const slots = await service.getSlotsByUserAndDate(
      7,
      '2030-01-10T03:00:00.000Z',
    );

    expect(slots.map(({ startTime }) => startTime)).toEqual(['08:00', '08:50']);
  });

  it('uses the America/Bahia calendar day when an instant crosses UTC midnight', async () => {
    const { service, appointmentRepository } = setup();

    const slots = await service.getSlotsByUserAndDate(
      7,
      '2030-01-11T02:30:00.000Z',
    );

    expect(slots.map(({ startTime }) => startTime)).toEqual(['08:00', '08:50']);
    const where = appointmentRepository.find.mock.calls[0][0].where;
    expect(where.initialDate.value).toEqual(
      new Date('2030-01-11T03:00:00.000Z'),
    );
    expect(where.endDate.value).toEqual(new Date('2030-01-10T03:00:00.000Z'));
  });

  it('preserves date-only queries as the requested Bahia calendar date', async () => {
    const { service } = setup();

    const slots = await service.getSlotsByUserAndDate(7, '2030-01-10');

    expect(slots.map(({ startTime }) => startTime)).toEqual(['08:00', '08:50']);
  });
});

describe('SchedulesService.hasAvailableSlot', () => {
  it('only accepts an exact available slot boundary', async () => {
    const { service } = setup();

    await expect(
      service.hasAvailableSlot(
        7,
        new Date('2030-01-10T11:00:00.000Z'),
        new Date('2030-01-10T11:50:00.000Z'),
      ),
    ).resolves.toBe(true);

    await expect(
      service.hasAvailableSlot(
        7,
        new Date('2030-01-10T11:01:00.000Z'),
        new Date('2030-01-10T11:51:00.000Z'),
      ),
    ).resolves.toBe(false);
  });
});
