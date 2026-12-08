import 'reflect-metadata';
import { describe, expect, it } from 'vitest';
import {
  hasPagination,
  paginatedResponse,
  paginationValues,
} from './pagination.dto.js';

describe('pagination helpers', () => {
  it('only enables pagination when a page parameter was supplied', () => {
    expect(hasPagination({})).toBe(false);
    expect(hasPagination({ search: 'trainee' })).toBe(false);
    expect(hasPagination({ page: 1 })).toBe(true);
    expect(hasPagination({ pageSize: 10 })).toBe(true);
  });

  it('applies the standard page size and calculates offsets', () => {
    expect(paginationValues({})).toEqual({
      page: 1,
      pageSize: 25,
      skip: 0,
      take: 25,
    });
    expect(paginationValues({ page: 3, pageSize: 20 })).toEqual({
      page: 3,
      pageSize: 20,
      skip: 40,
      take: 20,
    });
  });

  it('returns stable metadata for populated and empty results', () => {
    expect(paginatedResponse(['a', 'b'], 21, 2, 20)).toEqual({
      data: ['a', 'b'],
      meta: { page: 2, pageSize: 20, total: 21, totalPages: 2 },
    });
    expect(paginatedResponse([], 0, 1, 20).meta.totalPages).toBe(0);
  });
});
