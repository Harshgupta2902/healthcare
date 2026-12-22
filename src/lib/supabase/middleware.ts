import { createServerClient } from '@supabase/ssr'
import { NextResponse, type NextRequest } from 'next/server'
import { safeInternalRedirect } from '@/lib/safe-redirect'

const PUBLIC_PREFIXES = [
    '/auth',
    '/consultants',
    '/book-consultation',
    '/blog',
    '/unsubscribe',
    '/contact',
    '/privacy',
    '/terms',
    '/about',
    '/how-it-works',
    '/support',
    '/services',
    '/specialists',
    '/accessibility',
    '/provider',
    '/~offline',
] as const

function isPublicPath(pathname: string): boolean {
    if (pathname === '/') return true
    return PUBLIC_PREFIXES.some(
        (prefix) => pathname === prefix || pathname.startsWith(`${prefix}/`),
    )
}

export async function updateSession(request: NextRequest) {
    let supabaseResponse = NextResponse.next({
        request,
    })

    const supabase = createServerClient(
        process.env.NEXT_PUBLIC_SUPABASE_URL!,
        process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
        {
            cookies: {
                getAll() {
                    return request.cookies.getAll()
                },
                setAll(cookiesToSet) {
                    cookiesToSet.forEach(({ name, value }) => request.cookies.set(name, value))
                    supabaseResponse = NextResponse.next({
                        request,
                    })
                    cookiesToSet.forEach(({ name, value, options }) =>
                        supabaseResponse.cookies.set(name, value, options)
                    )
                },
            },
        }
    )

    // IMPORTANT: Avoid writing any logic between createServerClient and
    // supabase.auth.getUser(). A simple mistake could make it very hard to debug
    // issues with users being randomly logged out.

    const {
        data: { user },
    } = await supabase.auth.getUser()

    const pathname = request.nextUrl.pathname

    // Admin route protection - check role from database
    if (pathname.startsWith('/application/enter')) {
        if (!user) {
            const url = request.nextUrl.clone()
            url.pathname = '/'
            url.search = ''
            url.searchParams.set('auth', 'login')
            url.searchParams.set('redirect', '/application/enter')
            return NextResponse.redirect(url)
        }

        const { data: userData } = await supabase
            .from('users')
            .select('role')
            .eq('id', user.id)
            .single()

        if (!userData || userData.role !== 'admin') {
            const url = request.nextUrl.clone()
            url.pathname = '/'
            url.search = ''
            return NextResponse.redirect(url)
        }
    }

    // Internal product docs — admin only
    if (pathname.startsWith('/docs')) {
        if (!user) {
            const url = request.nextUrl.clone()
            url.pathname = '/'
            url.search = ''
            url.searchParams.set('auth', 'login')
            url.searchParams.set('redirect', safeInternalRedirect(pathname) ?? '/docs')
            return NextResponse.redirect(url)
        }

        const { data: userData } = await supabase
            .from('users')
            .select('role')
            .eq('id', user.id)
            .single()

        if (!userData || userData.role !== 'admin') {
            const url = request.nextUrl.clone()
            url.pathname = '/'
            url.search = ''
            return NextResponse.redirect(url)
        }
    }

    // Redirect professionals away from the public consultants directory (DB role)
    if (user && pathname.includes('/consultants')) {
        const { data: userData } = await supabase
            .from('users')
            .select('role')
            .eq('id', user.id)
            .single()

        if (userData?.role === 'professional') {
            const url = request.nextUrl.clone()
            url.pathname = '/'
            url.search = ''
            return NextResponse.redirect(url)
        }
    }

    // Legacy /login and /register URLs → open auth modal on home
    if (pathname === '/login' || pathname.startsWith('/login/')) {
        const url = request.nextUrl.clone()
        const redirect = safeInternalRedirect(url.searchParams.get('redirect'))
        const registered = url.searchParams.get('registered')
        url.pathname = '/'
        url.search = ''
        url.searchParams.set('auth', 'login')
        if (redirect) url.searchParams.set('redirect', redirect)
        if (registered === 'true') url.searchParams.set('registered', 'true')
        return NextResponse.redirect(url)
    }

    if (pathname === '/register' || pathname.startsWith('/register/')) {
        const url = request.nextUrl.clone()
        const redirect = safeInternalRedirect(url.searchParams.get('redirect'))
        const role = url.searchParams.get('role')
        url.pathname = '/'
        url.search = ''
        url.searchParams.set('auth', 'signup')
        if (redirect) url.searchParams.set('redirect', redirect)
        if (role === 'client' || role === 'professional') url.searchParams.set('role', role)
        return NextResponse.redirect(url)
    }

    if (
        !user &&
        !isPublicPath(pathname) &&
        !pathname.startsWith('/application/enter')
    ) {
        const url = request.nextUrl.clone()
        const returnTo = safeInternalRedirect(pathname + request.nextUrl.search)
        url.pathname = '/'
        url.search = ''
        url.searchParams.set('auth', 'login')
        if (returnTo) url.searchParams.set('redirect', returnTo)
        return NextResponse.redirect(url)
    }

    // IMPORTANT: You *must* return the supabaseResponse object as it is.
    return supabaseResponse
}
