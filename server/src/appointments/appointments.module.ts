import { Module } from '@nestjs/common';
import { AppointmentsService } from './appointments.service.js';
import { AppointmentsController } from './appointments.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Appointment } from './entities/appointment.entity.js';
import { AppointmentsPolicy } from './appointments.policy.js';
import { AuthModule } from '../auth/auth.module.js';
import { GeneralSettingsModule } from '../settings/general-settings.module.js';
import { MailModule } from '../mail/mail.module.js';
import { SchedulesModule } from '../schedules/schedules.module.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([Appointment]),
    AuthModule,
    GeneralSettingsModule,
    MailModule,
    SchedulesModule,
  ],
  controllers: [AppointmentsController],
  providers: [AppointmentsService, AppointmentsPolicy],
})
export class AppointmentsModule {}
