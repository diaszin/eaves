import { keepPreviousData, useQuery } from '@tanstack/react-query'
import { useState } from 'react'
import clsx from 'clsx'
import { useLocation } from 'react-router-dom'
import { userQueryKeys, usersService } from '@/features/users/services/users.service'
import { Badge } from '@/shared/components/ui/Badge'
import { LoadingSpinner } from '@/shared/components/ui/LoadingSpinner'
import { PaginationControls } from '@/shared/components/ui/PaginationControls'
import { useDebouncedValue } from '@/shared/hooks/useDebouncedValue'

interface TraineesListProps {
  search: string
  onSelect: (id: number) => void
  userRole?: string
}

export function TraineesList({ search, onSelect, userRole }: TraineesListProps) {
  const location = useLocation()
  const [page, setPage] = useState(1)
  const searchQuery = useDebouncedValue(search.trim())
  const pageSize = 20
  const { data, isLoading, isFetching, isError, refetch } = useQuery({
    queryKey: userQueryKeys.list({ role: 'trainee', search: searchQuery, page, pageSize }),
    queryFn: () => usersService.listPage({ role: 'trainee', search: searchQuery, page, pageSize }),
    placeholderData: keepPreviousData,
  })

  if (isLoading) return <LoadingSpinner centered />
  if (isError) {
    return (
      <div className="p-4 text-sm text-red-600">
        <p>Erro ao carregar estagiários.</p>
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

  const visible =
    userRole === 'lobby'
      ? (data?.data ?? []).filter((user) => user.role !== 'coordinator')
      : (data?.data ?? [])

  return (
    <>
      <ul>
        {visible.map((user) => {
          const isActive = location.pathname === `/trainees/${user.id}`

          return (
            <li key={user.id}>
              <button
                onClick={() => onSelect(user.id)}
                className={clsx(
                  'w-full border-b border-slate-50 px-4 py-3 text-left transition-colors hover:bg-slate-50',
                  isActive && 'border-l-2 border-l-indigo-600 bg-indigo-50',
                )}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="truncate text-sm font-medium text-slate-800">
                    {user.profile?.fullname ?? user.email}
                  </span>
                  <Badge role={user.role} />
                </div>
                <div className="mt-0.5 truncate text-xs text-slate-500">{user.email}</div>
              </button>
            </li>
          )
        })}
        {visible.length === 0 && (
          <li className="py-10 text-center text-sm text-slate-400">Nenhum usuário encontrado</li>
        )}
      </ul>
      {data && (
        <PaginationControls meta={data.meta} onPageChange={setPage} isLoading={isFetching} />
      )}
    </>
  )
}
