<?php

namespace App\Http\Middleware;

use Illuminate\Auth\Middleware\Authenticate as Middleware;
use Illuminate\Http\Request;

class Authenticate extends Middleware
{
    /**
     * Get the path the user should be redirected to when they are not authenticated.
     */
    protected function redirectTo(Request $request): ?string
    {
        // Para rutas API, retornar null (no redirigir, solo JSON)
        if ($request->is('api/*')) {
            return null;
        }

        // Solo para rutas web redirigir al login
        return $request->expectsJson() ? null : route('login');
    }
}
