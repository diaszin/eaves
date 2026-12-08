import { ChevronLeft, ChevronRight } from 'lucide-react'
import type { PaginationMeta } from '@/shared/utils/pagination'

interface PaginationControlsProps {
  meta: PaginationMeta
  onPageChange: (page: number) => void
  isLoading?: boolean
}

export function PaginationControls({
  meta,
  onPageChange,
  isLoading = false,
}: PaginationControlsProps) {
  if (meta.totalPages <= 1) return null

  const firstItem = (meta.page - 1) * meta.pageSize + 1
  const lastItem = Math.min(meta.page * meta.pageSize, meta.total)

  return (
    <nav
      aria-label="Paginação"
      className="flex items-center justify-between gap-2 border-t border-slate-100 px-3 py-2 text-xs text-slate-500"
    >
      <span>
        {firstItem}–{lastItem} de {meta.total}
      </span>
      <div className="flex items-center gap-1">
        <button
          type="button"
          aria-label="Página anterior"
          disabled={isLoading || meta.page <= 1}
          onClick={() => onPageChange(meta.page - 1)}
          className="rounded p-1 hover:bg-slate-100 disabled:cursor-not-allowed disabled:opacity-40"
        >
          <ChevronLeft className="h-4 w-4" />
        </button>
        <span aria-current="page">
          {meta.page} / {meta.totalPages}
        </span>
        <button
          type="button"
          aria-label="Próxima página"
          disabled={isLoading || meta.page >= meta.totalPages}
          onClick={() => onPageChange(meta.page + 1)}
          className="rounded p-1 hover:bg-slate-100 disabled:cursor-not-allowed disabled:opacity-40"
        >
          <ChevronRight className="h-4 w-4" />
        </button>
      </div>
    </nav>
  )
}
