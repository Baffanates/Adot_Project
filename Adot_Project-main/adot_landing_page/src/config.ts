import { Pathnames } from 'next-intl/navigation';

export const locales = ['en', 'am'] as const;

export const pathnames = {
  '/': '/',
  '/pathnames': {
    en: '/pathnames',
    am: '/pathnames',
  },
} satisfies Pathnames<typeof locales>;

export type AppPathnames = keyof typeof pathnames;