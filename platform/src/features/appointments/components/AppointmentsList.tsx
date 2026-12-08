import { useState } from 'react'
import { keepPreviousData, useQuery } from '@tanstack/react-query'
import clsx from 'clsx'
import { useLocation } from 'react-router-dom'
import { appointmentsService } from '@/features/appointments/services/appointments.service'
import { LoadingSpinner } from '@/shared/components/ui/LoadingSpinner'
import { formatDate } from '@/shared/utils/formatDate'
import { PaginationControls } from '@/shared/components/ui/PaginationControls'
import { useDebouncedValue } from '@/shared/hooks/useDebouncedValue'

interface AppointmentsListProps {
  search: string
  onSelect: (patientId: number) => void
}

export function AppointmentsList({ search, onSelect }: AppointmentsListProps) {
  const location = useLocation()
  const [page, setPage] = useState(1)
  const searchQuery = useDebouncedValue(search.trim())
  const pageSize = 20
  const { data, isLoading, isFetching, isError, refetch } = useQuery({
    queryKey: ['appointments', 'patients', { page, pageSize, search: searchQuery }],
    queryFn: () =>
      appointmentsService.listPatientSummaries({ page, pageSize, search: searchQuery }),
    placeholderData: keepPreviousData,
  })

  if (isLoading) return <LoadingSpinner centered />
  if (isError) {
    return (
      <div className="p-4 text-sm text-red-600">
        <p>Erro ao carregar agendamentos.</p>
        <button
          type="button"
          onClick={() => refetch()}
          className="mt-2 font-medium underline hover:text-red-700"
        >
          Tentar novamente
        </button>
      </div>
    )
  }

  return (
    <>
      <ul>
        {(data?.data ?? []).map((patient) => {
          const isActive = location.pathname === `/appointments/patient/${patient.patientId}`

          return (
            <li key={patient.patientId}>
              <button
                onClick={() => onSelect(patient.patientId)}
                className={clsx(
                  'w-full border-b border-slate-50 px-4 py-3 text-left transition-colors hover:bg-slate-50',
                  isActive && 'border-l-2 border-l-indigo-600 bg-indigo-50',
                )}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="truncate text-sm font-medium text-slate-800">
                    {patient.displayName}
                  </span>
                  <span className="flex-shrink-0 rounded-full bg-indigo-100 px-2 py-0.5 text-xs font-semibold text-indigo-700">
                    {patient.appointmentCount}{' '}
                    {patient.appointmentCount === 1 ? 'agendamento' : 'agendamentos'}
                  </span>
                </div>
                <div className="mt-0.5 text-xs text-slate-500">
                  Último: {formatDate(patient.lastAppointmentAt)}
                </div>
              </button>
            </li>
          )
        })}
        {(data?.data.length ?? 0) === 0 && (
          <li className="py-10 text-center text-sm text-slate-400">
            Nenhum agendamento encontrado
          </li>
        )}
      </ul>
      {data && (
        <PaginationControls meta={data.meta} onPageChange={setPage} isLoading={isFetching} />
      )}
    </>
  )
}
