import { IsEnum, IsOptional } from 'class-validator';
import { Role } from '../../auth/entities/user.entity.js';
import { PaginationQueryDto } from '../../common/pagination.dto.js';

export class ListEmployeesQueryDto extends PaginationQueryDto {
  @IsOptional()
  @IsEnum(Role)
  role?: Role;
}
