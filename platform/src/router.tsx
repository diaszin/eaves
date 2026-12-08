import { lazy, Suspense, type LazyExoticComponent, type ReactElement } from 'react'
import { createBrowserRouter, Navigate } from 'react-router-dom'
import { ProtectedLayout } from '@/shared/components/layout/ProtectedLayout'
import { LoadingSpinner } from '@/shared/components/ui/LoadingSpinner'

const LoginPage = lazy(() => import('@/features/auth/screens/LoginPage'))
const DashboardPage = lazy(() => import('@/features/dashboard/screens/DashboardPage'))
const AppointmentsPage = lazy(() => import('@/features/appointments/screens/AppointmentsPage'))
const SchedulesPage = lazy(() => import('@/features/schedules/screens/SchedulesPage'))
const UsersPage = lazy(() => import('@/features/users/screens/UsersPage'))
const SurveysPage = lazy(() => import('@/features/surveys/screens/SurveysPage'))
const JournalsPage = lazy(() => import('@/features/journals/screens/JournalsPage'))
const ProfilePage = lazy(() => import('@/features/profile/screens/ProfilePage'))
const GeneralSettingsPage = lazy(() => import('@/features/settings/screens/GeneralSettingsPage'))

function lazyPage(Component: LazyExoticComponent<() => ReactElement>) {
  return (
    <Suspense fallback={<LoadingSpinner centered />}>
      <Component />
    </Suspense>
  )
}

export const router = createBrowserRouter(
  [
    {
      path: '/login',
      element: lazyPage(LoginPage),
    },
    {
      path: '/',
      element: <ProtectedLayout />,
      children: [
        {
          index: true,
          element: <Navigate to="/dashboard" replace />,
        },
        {
          path: 'dashboard',
          element: lazyPage(DashboardPage),
        },
        {
          path: 'appointments',
          element: lazyPage(AppointmentsPage),
        },
        {
          path: 'appointments/patient/:patientId',
          element: lazyPage(AppointmentsPage),
        },
        {
          path: 'appointments/:id',
          element: lazyPage(AppointmentsPage),
        },
        {
          path: 'schedules',
          element: lazyPage(SchedulesPage),
        },
        {
          path: 'schedules/:id',
          element: lazyPage(SchedulesPage),
        },
        {
          path: 'trainees',
          element: lazyPage(UsersPage),
        },
        {
          path: 'trainees/:id',
          element: lazyPage(UsersPage),
        },
        {
          path: 'surveys',
          element: lazyPage(SurveysPage),
        },
        {
          path: 'surveys/patient/:patientId',
          element: lazyPage(SurveysPage),
        },
        {
          path: 'surveys/:id',
          element: lazyPage(SurveysPage),
        },
        {
          path: 'journals',
          element: lazyPage(JournalsPage),
        },
        {
          path: 'journals/:id',
          element: lazyPage(JournalsPage),
        },
        {
          path: 'profile',
          element: lazyPage(ProfilePage),
        },
        {
          path: 'settings',
          element: lazyPage(GeneralSettingsPage),
        },
      ],
    },
  ],
  { basename: (import.meta.env.BASE_URL ?? '/').replace(/\/$/, '') },
)
