import {
  BadRequestException,
  InternalServerErrorException,
  Injectable,
  NotFoundException,
  UnauthorizedException,
} from '@nestjs/common';
import { CreateUserDTO } from './dto/create.dto.js';
import { AuthLoginDTO } from './dto/login.dto.js';
import { MicrosoftLoginDTO } from './dto/microsoft-login.dto.js';
import * as bcrypt from 'bcrypt';
import { InjectDataSource, InjectRepository } from '@nestjs/typeorm';
import { DataSource, Repository } from 'typeorm';
import { Role, User } from './entities/user.entity.js';
import { PasswordHasher, TokenService } from '@nestjs/authentication';
import { Profile } from './entities/profile.entity.js';
import { ConfigService } from '@nestjs/config';
import { MicrosoftService } from '../microsoft/microsoft.service.js';
import { UpdateUserDTO } from './dto/update.dto.js';
import { ChangePasswordDTO } from './dto/change-password.dto.js';

@Injectable()
export class AuthService {
  constructor(
    @InjectRepository(User) private readonly users: Repository<User>,
    @InjectDataSource() private readonly dataSource: DataSource,
    private readonly tokenService: TokenService,
    private readonly microsoftService: MicrosoftService,
    @InjectRepository(Profile)
    private readonly profileRepository: Repository<Profile>,
    private readonly passwordHasherService: PasswordHasher,
  ) {}

  async create(createAuthDto: CreateUserDTO) {
    const isEmailSigned =
      (await this.users.countBy({
        email: createAuthDto.email,
      })) > 0;

    if (isEmailSigned) {
      throw new BadRequestException(
        'Esse e-mail já foi cadastrado. Faça login ao invés de criar uma nova conta',
      );
    }

    const hashedPassword = await this.passwordHasherService.hash(
      createAuthDto.password,
    );

    let role: Role = Role.PATIENT;

    const [username, domain] = createAuthDto.email.split('@');
    const emailRoleIdentifier = domain.split('.')[0];

    if (emailRoleIdentifier === 'professores') {
      role = Role.PROFESSOR;
    }

    return await this.dataSource.transaction(async (transaction) => {
      const profile = transaction.create(Profile, {
        cep: createAuthDto.cep,
        document: createAuthDto.document,
        emergencyPhone: createAuthDto.emergencyPhone,
        fullname: createAuthDto.fullname,
        incomeBraket: createAuthDto.incomeBraket,
        race: createAuthDto.race,
        birthday: createAuthDto.birthDate,
      });

      const savedProfile = await transaction.save(profile);

      const user = transaction.create(User, {
        email: createAuthDto.email,
        password: hashedPassword,
        role: role,
        profile: savedProfile,
      });

      await transaction.save(user);

      return user;
    });
  }

  async login(dto: AuthLoginDTO) {
    const user = await this.users.findOne({
      where: { email: dto.email },
      relations: { profile: true },
      select: {
        id: true,
        password: true,
        role: true,
        profile: {
          fullname: true,
        },
      },
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    const isPasswordValid = await this.passwordHasherService.verify(
      dto.password,
      user.password,
    );

    if (!isPasswordValid) {
      const isBcryptPasswordValid = this.compareOldAlgorithmPassword(
        dto.password,
        user.password,
      );

      if (isBcryptPasswordValid) {
        await this.updatePassword(user.id.toString(), dto.password);
      } else {
        throw new NotFoundException('Email ou senha está incorreto !');
      }
    }

    const token = await this.tokenService.issue(user.id.toString(), {
      method: 'password',
      claims: { amr: ['pwd'], profile: { ...user.profile, role: user.role } },
    });

    return { access_token: token.accessToken, expires: token.expiresIn };
  }

  async loginWithMicrosoft(dto: MicrosoftLoginDTO) {
    const microsoftLoginData =
      await this.microsoftService.getMicrosoftExternalData(dto);

    const user = await this.users.findOne({
      where: { email: microsoftLoginData.email },
      relations: { profile: true },
      select: {
        id: true,
        password: true,
        profile: {
          fullname: true,
        },
      },
    });
    if (!user) {
      throw new NotFoundException({
        email: microsoftLoginData.email,
      });
    }

    console.log('Passou aqui');

    const token = await this.tokenService.issue(user.id.toString(), {
      method: 'microsoft',
      claims: { amr: ['microsoft'], profile: user.profile },
    });

    return { access_token: token.accessToken, expires: token.expiresIn };
  }

  findUser(id: number) {
    return this.users.findOneBy({
      id: id,
    });
  }

  findByEmail(email: string) {
    return this.users.findOneBy({
      email: email,
    });
  }

  private hashPassword(password: string): string {
    const saltRounds = 10;

    return bcrypt.hashSync(password, saltRounds);
  }

  private compareOldAlgorithmPassword(
    password: string,
    hashedPassword: string,
  ): boolean {
    return bcrypt.compareSync(password, hashedPassword);
  }

  async getProfile(userId: number): Promise<Omit<User, 'password'> | null> {
    const profile = await this.users.findOne({
      where: {
        id: userId,
      },
      relations: {
        profile: true,
      },
      select: {
        id: true,
        email: true,
        profile: true,
        role: true,
      },
    });

    return profile;
  }

  async update(id: number, updateDTO: UpdateUserDTO) {
    const user = await this.users.findOne({
      where: { id: id },
      relations: {
        profile: true,
      },
    });

    if (!user) {
      throw new NotFoundException('Usuário não encontrado');
    }

    const profileUpdates: Partial<Profile> = {
      fullname: updateDTO.fullname,
      document: updateDTO.document,
      race: updateDTO.race,
      incomeBraket: updateDTO.incomeBraket,
      emergencyPhone: updateDTO.emergencyPhone,
      cep: updateDTO.cep,
    };

    if (updateDTO.birthDate !== undefined) {
      profileUpdates.birthday = updateDTO.birthDate;
    }

    if (Object.values(profileUpdates).some((value) => value !== undefined)) {
      await this.profileRepository.update(user.profile.id, profileUpdates);
    }

    if (updateDTO.email) {
      await this.users.update(id, {
        email: updateDTO.email,
      });
    }
  }

  async changePassword(id: number, changePasswordDTO: ChangePasswordDTO) {
    const newPasswordHashed = await this.passwordHasherService.hash(
      changePasswordDTO.newPassword,
    );

    const user = await this.users.findOneBy({
      id: id,
    });

    if (!user) {
      throw new NotFoundException('Usuário não encontrado');
    }

    const isPasswordValid = await this.passwordHasherService.verify(
      changePasswordDTO.oldPassword,
      user.password,
    );

    if (!isPasswordValid) {
      const isBcryptPasswordValid = this.compareOldAlgorithmPassword(
        changePasswordDTO.oldPassword,
        user.password,
      );

      if (!isBcryptPasswordValid) {
        throw new NotFoundException('A senha antiga não é correspodente');
      }
    }

    user.password = newPasswordHashed;

    this.users.save(user);
  }

  async updatePassword(id: string, newPassword: string) {
    const newPasswordHashed =
      await this.passwordHasherService.hash(newPassword);

    return this.updatePasswordHash(id, newPasswordHashed);
  }

  async updatePasswordHash(id: string, passwordHash: string) {
    const user = await this.users.findOneBy({
      id: +id,
    });

    if (!user) {
      throw new NotFoundException('Usuário não encontrado');
    }

    user.password = passwordHash;

    await this.users.save(user);

    return user;
  }
}
