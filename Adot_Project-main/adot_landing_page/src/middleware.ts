import { pathnames, locales } from './config';
import createMiddleware from 'next-intl/middleware';
import { NextRequest } from 'next/server';


const intlMiddleware = createMiddleware({
  // A list of all locales that are supported
  // Used when no locale matches
  defaultLocale: 'en',
  locales,
  pathnames,
});

export async function middleware(request: NextRequest) {
  const { pathname } = request.nextUrl;

  const foundLocale = locales.find(
    (locale) => pathname.startsWith(`/${locale}`) || pathname === `/${locale}`
  );

  return intlMiddleware(request);
}

export const config = {
  matcher: [
    '/((?!api|_next/static|_next/image|assets|.well-known|favicon.ico).*)',
  ],
};