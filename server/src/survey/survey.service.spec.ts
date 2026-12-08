import { describe, expect, it, vi } from 'vitest';
import { SurveyService } from './survey.service.js';

function record(id: number, questionId: number, score: number, date: string) {
  return {
    id,
    type: 'PHQ',
    answeredDate: new Date(date),
    question: { id: questionId, content: `Pergunta ${questionId}` },
    answer: { id: id * 10, score },
    answeredBy: {
      id: 7,
      email: 'paciente@example.com',
      profile: { fullname: 'Paciente Teste' },
    },
  };
}

function setup(records: ReturnType<typeof record>[]) {
  const surveyRepository = { find: vi.fn().mockResolvedValue(records) };
  const questionRepository = {
    find: vi.fn().mockResolvedValue([{ id: 1 }, { id: 2 }]),
  };
  const service = new SurveyService(
    surveyRepository as never,
    questionRepository as never,
    {} as never,
  );
  return { service };
}

describe('SurveyService.getAnsweredPHQ9Surveys', () => {
  it('inclui a categoria PHQ em cada resposta', async () => {
    const { service } = setup([
      record(1, 1, 2, '2026-11-10T12:00:00Z'),
      record(2, 2, 1, '2026-11-10T12:01:00Z'),
    ]);

    const result = await service.getAnsweredPHQ9Surveys();

    expect(result).toHaveLength(1);
    expect(result[0].category).toBe('PHQ');
  });

  it('agrupa registros do mesmo paciente no mesmo dia somando a pontuação', async () => {
    const { service } = setup([
      record(1, 1, 2, '2026-11-10T12:00:00Z'),
      record(2, 2, 1, '2026-11-10T12:01:00Z'),
      record(3, 1, 3, '2026-11-11T12:00:00Z'),
    ]);

    const result = await service.getAnsweredPHQ9Surveys();

    expect(result).toHaveLength(2);
    expect(result[0].totalScore).toBe(3);
    expect(result[0].answers).toHaveLength(2);
    expect(result[1].totalScore).toBe(3);
    expect(result.every((r) => r.category === 'PHQ')).toBe(true);
  });
});

describe('SurveyService.getAnsweredPHQ9PatientSummaries', () => {
  it('paginates patients with response counts grouped by the local day', async () => {
    const countQb = {
      select: vi.fn().mockReturnThis(),
      getRawOne: vi.fn().mockResolvedValue({ total: '9' }),
    };
    const pageQb = {
      select: vi.fn().mockReturnThis(),
      addSelect: vi.fn().mockReturnThis(),
      groupBy: vi.fn().mockReturnThis(),
      addGroupBy: vi.fn().mockReturnThis(),
      orderBy: vi.fn().mockReturnThis(),
      addOrderBy: vi.fn().mockReturnThis(),
      offset: vi.fn().mockReturnThis(),
      limit: vi.fn().mockReturnThis(),
      getRawMany: vi.fn().mockResolvedValue([
        {
          patientId: '7',
          email: 'paciente@example.com',
          fullname: 'Paciente Teste',
          responseCount: '12',
          lastResponseAt: '2026-12-01T10:00:00.000Z',
        },
      ]),
    };
    const qb = {
      innerJoin: vi.fn().mockReturnThis(),
      leftJoin: vi.fn().mockReturnThis(),
      where: vi.fn().mockReturnThis(),
      andWhere: vi.fn().mockReturnThis(),
      clone: vi.fn().mockReturnValueOnce(countQb).mockReturnValueOnce(pageQb),
    };
    const surveyRepository = {
      createQueryBuilder: vi.fn().mockReturnValue(qb),
    };
    const service = new SurveyService(
      surveyRepository as never,
      {} as never,
      {} as never,
    );

    const result = await service.getAnsweredPHQ9PatientSummaries({
      page: 2,
      pageSize: 5,
      search: 'Paciente',
    });

    expect(qb.where).toHaveBeenCalledWith('survey.type = :type', {
      type: 'PHQ',
    });
    expect(qb.andWhere).toHaveBeenCalledWith(
      '(patient.email ILIKE :search OR profile.fullname ILIKE :search)',
      { search: '%Paciente%' },
    );
    expect(pageQb.addSelect).toHaveBeenCalledWith(
      expect.stringContaining("AT TIME ZONE 'America/Bahia'"),
      'responseCount',
    );
    expect(pageQb.offset).toHaveBeenCalledWith(5);
    expect(pageQb.limit).toHaveBeenCalledWith(5);
    expect(result).toEqual({
      data: [
        {
          patientId: 7,
          email: 'paciente@example.com',
          displayName: 'Paciente Teste',
          responseCount: 12,
          lastResponseAt: '2026-12-01T10:00:00.000Z',
        },
      ],
      meta: { page: 2, pageSize: 5, total: 9, totalPages: 2 },
    });
  });
});
