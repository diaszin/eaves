import { http } from '@/shared/http.client'
import type { PaginatedResponse, PaginationParams } from '@/shared/utils/pagination'

export type AppointmentStatus = 'scheduled' | 'confirmed' | 'completed' | 'cancelled' | 'no_show'

export interface Appointment {
  id: number
  date?: string
  time?: string
  initialDate?: string
  endDate?: string
  status?: AppointmentStatus
  notes?: string
  patient?: {
    id: number
    email: string
    profile?: { fullname: string }
  }
  professional?: {
    id: number
    email: string
    profile?: { fullname: string }
  }
  therapist?: {
    id: number
    email: string
    profile?: { fullname: string }
  }
  createdAt?: string
  updatedAt?: string
}

export interface MonthlyAppointmentCount {
  /** Mês no formato YYYY-MM */
  month: string
  count: number
}

export interface PatientAppointmentSummary {
  patientId: number
  email: string
  displayName: string
  appointmentCount: number
  lastAppointmentAt: string
}

export interface CreateAppointmentDto {
  initialDate: string
  patientEmail: string
  professionalId: number
  notes?: string
}

export interface UpdateAppointmentDto {
  date?: string
  time?: string
  status?: AppointmentStatus
  notes?: string
}

export const appointmentsService = {
  list: async (params?: Record<string, string | number | undefined>): Promise<Appointment[]> => {
    const data = await http.get<Appointment[]>('/appointments', { params }).then((r) => r.data)

    if (Array.isArray(data)) {
      return data
    }
    return []
  },

  listAll: async (): Promise<Appointment[]> => {
    const data = await http.get<Appointment[]>('/appointments/all').then((r) => r.data)

    return Array.isArray(data) ? data : []
  },

  listPatientSummaries: (
    params: PaginationParams & { search?: string },
  ): Promise<PaginatedResponse<PatientAppointmentSummary>> =>
    http
      .get<PaginatedResponse<PatientAppointmentSummary>>('/appointments/patients', { params })
      .then((r) => r.data),

  listByPatient: (patientId: number): Promise<Appointment[]> =>
    http.get<Appointment[]>(`/appointments/patients/${patientId}`).then((r) => r.data),

  getById: async (id: number): Promise<Appointment> => {
    return http.get<Appointment>(`/appointments/${id}`).then((r) => r.data)
  },

  monthlyByProfessional: (professionalId: number): Promise<MonthlyAppointmentCount[]> =>
    http
      .get<MonthlyAppointmentCount[]>(`/appointments/professionals/${professionalId}/monthly-count`)
      .then((r) => r.data),

  create: (dto: CreateAppointmentDto) =>
    http.post<Appointment>('/appointments', dto).then((r) => r.data),

  update: (id: number, dto: UpdateAppointmentDto) =>
    http.patch<Appointment>(`/appointments/${id}`, dto).then((r) => r.data),

  cancel: (id: number) =>
    http
      .patch<{ id: number; status: AppointmentStatus }>(`/appointments/${id}/cancel`)
      .then((r) => r.data),

  remove: (id: number) => http.delete(`/appointments/${id}`).then((r) => r.data),
}
