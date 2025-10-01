<?php

namespace App\Exceptions;

use Illuminate\Auth\AuthenticationException;
use Illuminate\Foundation\Exceptions\Handler as ExceptionHandler;
use Throwable;

class Handler extends ExceptionHandler
{
    /**
     * The list of the inputs that are never flashed to the session on validation exceptions.
     *
     * @var array<int, string>
     */
    protected $dontFlash = [
        'current_password',
        'password',
        'password_confirmation',
    ];

    /**
     * Register the exception handling callbacks for the application.
     */
    public function register(): void
    {
        $this->reportable(function (Throwable $e) {
            //
        });
    }

    protected function unauthenticated($request, AuthenticationException $exception)
    {
        // Para rutas API, retornar JSON en lugar de redirigir
        if ($request->is('api/*')) {
            return response()->json([
                'success' => false,
                'message' => 'No autenticado. Token requerido.',
                'error' => 'Unauthenticated'
            ], 401);
        }

        // Para rutas web, redirigir al login
        return redirect()->guest(route('login'));
    }
}
