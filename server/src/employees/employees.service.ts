import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Role, User } from '../auth/entities/user.entity.js';
import { Repository } from 'typeorm';
import {
  hasPagination,
  paginatedResponse,
  PaginatedResponse,
  PaginationQueryDto,
  paginationValues,
} from '../common/pagination.dto.js';

@Injectable()
export class EmployeesService {
  constructor(
    @InjectRepository(User) private readonly userRepository: Repository<User>,
  ) {}

  async findEmployeesByRole(
    role?: string,
    query: PaginationQueryDto = {},
  ): Promise<User[] | PaginatedResponse<User>> {
    const mappedRole = {
      coordinator: Role.COORDINATOR,
      trainee: Role.TRAINEE,
      lobby: Role.LOBBY,
      professor: Role.PROFESSOR,
      patient: Role.PATIENT,
    }[role ? role.toLowerCase() : 'trainee'];

    const qb = this.userRepository
      .createQueryBuilder('employee')
      .leftJoinAndSelect('employee.profile', 'profile')
      .where('employee.role = :role', { role: mappedRole })
      .select([
        'employee.id',
        'employee.email',
        'employee.role',
        'profile.fullname',
        'profile.emergencyPhone',
        'profile.birthday',
      ])
      .orderBy('profile.fullname', 'ASC')
      .addOrderBy('employee.id', 'ASC');

    const search = query.search?.trim();
    if (search) {
      qb.andWhere(
        '(employee.email ILIKE :search OR profile.fullname ILIKE :search)',
        { search: `%${search}%` },
      );
    }

    if (!hasPagination(query)) {
      return qb.getMany();
    }

    const { page, pageSize, skip, take } = paginationValues(query);
    qb.skip(skip).take(take);
    const [data, total] = await qb.getManyAndCount();
    return paginatedResponse(data, total, page, pageSize);
  }

  async findEmployeeById(id: string) {
    return this.userRepository.findOne({
      where: { id: +id },
      select: {
        id: true,
        email: true,
        role: true,
        profile: {
          fullname: true,
          emergencyPhone: true,
          birthday: true,
        },
      },
      relations: {
        profile: true,
      },
    });
  }
}
