import { keepPreviousData, useQuery } from '@tanstack/react-query'
import { useState } from 'react'
import clsx from 'clsx'
import { useLocation } from 'react-router-dom'
import { schedulesService } from '@/features/schedules/services/schedules.service'
import { LoadingSpinner } from '@/shared/components/ui/LoadingSpinner'
import { formatDate } from '@/shared/utils/formatDate'
import { PaginationControls } from '@/shared/components/ui/PaginationControls'
import { useDebouncedValue } from '@/shared/hooks/useDebouncedValue'

interface SchedulesListProps {
  search: string
  onSelect: (id: number) => void
}

export function SchedulesList({ search, onSelect }: SchedulesListProps) {
  const location = useLocation()
  const [page, setPage] = useState(1)
  const searchQuery = useDebouncedValue(search.trim())
  const pageSize = 20
  const { data, isLoading, isFetching, isError, refetch } = useQuery({
    queryKey: ['schedules', 'list', { page, pageSize, search: searchQuery }],
    queryFn: () => schedulesService.listPage({ page, pageSize, search: searchQuery }),
    placeholderData: keepPreviousData,
  })

  if (isLoading) return <LoadingSpinner centered />
  if (isError) {
    return (
      <div className="p-4 text-sm text-red-600">
        <p>Erro ao carregar escalas.</p>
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
        {(data?.data ?? []).map((schedule) => {
          const isActive = location.pathname === `/schedules/${schedule.id}`
          const shiftsCount = schedule.shifts?.length ?? 0

          return (
            <li key={schedule.id}>
              <button
                onClick={() => onSelect(schedule.id)}
                className={clsx(
                  'w-full border-b border-slate-50 px-4 py-3 text-left transition-colors hover:bg-slate-50',
                  isActive && 'border-l-2 border-l-indigo-600 bg-indigo-50',
                )}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="truncate text-sm font-medium text-slate-800">
                    {schedule.title}
                  </span>
                  <span
                    className={clsx(
                      'inline-flex items-center rounded-full px-2 py-0.5 text-xs font-semibold',
                      schedule.isActive
                        ? 'bg-green-100 text-green-700'
                        : 'bg-slate-100 text-slate-500',
                    )}
                  >
                    {schedule.isActive ? 'Ativa' : 'Inativa'}
                  </span>
                </div>
                <div className="mt-0.5 truncate text-xs text-slate-600">
                  {schedule.user?.profile?.fullname ?? schedule.user?.email ?? 'Sem profissional'}
                </div>
                <div className="mt-1 flex items-center justify-between text-xs text-slate-400">
                  <span>
                    {shiftsCount} {shiftsCount === 1 ? 'turno configurado' : 'turnos configurados'}
                  </span>
                  <span>{formatDate(schedule.startDate)}</span>
                </div>
              </button>
            </li>
          )
        })}
        {(data?.data.length ?? 0) === 0 && (
          <li className="py-10 text-center text-sm text-slate-400">Nenhuma escala encontrada</li>
        )}
      </ul>
      {data && (
        <PaginationControls meta={data.meta} onPageChange={setPage} isLoading={isFetching} />
      )}
    </>
  )
}
