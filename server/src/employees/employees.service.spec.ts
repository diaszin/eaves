import { beforeEach, describe, expect, it, vi } from 'vitest';
import { Role } from '../auth/entities/user.entity.js';
import { EmployeesService } from './employees.service.js';

function setup() {
  const qb = {
    leftJoinAndSelect: vi.fn().mockReturnThis(),
    where: vi.fn().mockReturnThis(),
    select: vi.fn().mockReturnThis(),
    orderBy: vi.fn().mockReturnThis(),
    addOrderBy: vi.fn().mockReturnThis(),
    andWhere: vi.fn().mockReturnThis(),
    skip: vi.fn().mockReturnThis(),
    take: vi.fn().mockReturnThis(),
    getMany: vi.fn().mockResolvedValue([{ id: 1 }]),
    getManyAndCount: vi.fn().mockResolvedValue([[{ id: 2 }], 21]),
  };
  const repository = { createQueryBuilder: vi.fn().mockReturnValue(qb) };
  const service = new EmployeesService(repository as never);

  return { service, repository, qb };
}

describe('EmployeesService.findEmployeesByRole', () => {
  let ctx: ReturnType<typeof setup>;

  beforeEach(() => {
    ctx = setup();
  });

  it('preserves the unpaginated array response for existing clients', async () => {
    const result = await ctx.service.findEmployeesByRole();

    expect(result).toEqual([{ id: 1 }]);
    expect(ctx.qb.where).toHaveBeenCalledWith('employee.role = :role', {
      role: Role.TRAINEE,
    });
    expect(ctx.qb.skip).not.toHaveBeenCalled();
  });

  it('applies search and returns paginated metadata when requested', async () => {
    const result = await ctx.service.findEmployeesByRole(Role.TRAINEE, {
      page: 2,
      pageSize: 20,
      search: 'Ana',
    });

    expect(ctx.qb.andWhere).toHaveBeenCalledWith(
      '(employee.email ILIKE :search OR profile.fullname ILIKE :search)',
      { search: '%Ana%' },
    );
    expect(ctx.qb.skip).toHaveBeenCalledWith(20);
    expect(ctx.qb.take).toHaveBeenCalledWith(20);
    expect(result).toEqual({
      data: [{ id: 2 }],
      meta: { page: 2, pageSize: 20, total: 21, totalPages: 2 },
    });
  });
});
