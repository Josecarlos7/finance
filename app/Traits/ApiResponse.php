<?php

namespace App\Traits;

trait ApiResponse
{
    /**
     * Respuesta de éxito
     */
    protected function successResponse($data = null, $message = null)
    {
        return response()->json([
            'success' => true,
            'data' => $data,
            'message' => $message,
        ], 200);
    }

    /**
     * Respuesta de error
     */
    protected function errorResponse($message = null, $errors = null)
    {
        return response()->json([
            'success' => false,
            'message' => $message,
            'errors' => $errors,
        ], 500);
    }

    /**
     * Respuesta para creación exitosa
     */
    protected function createdResponse($data = null, $message = 'Recurso creado exitosamente')
    {
        return $this->successResponse($data, $message, 201);
    }

    /**
     * Respuesta para actualización exitosa
     */
    protected function updatedResponse($data = null, $message = 'Recurso actualizado exitosamente')
    {
        return $this->successResponse($data, $message, 200);
    }

    /**
     * Respuesta para eliminación exitosa
     */
    protected function deletedResponse($message = 'Recurso eliminado exitosamente')
    {
        return $this->successResponse(null, $message, 200);
    }

    /**
     * Respuesta para recurso no encontrado
     */
    protected function notFoundResponse($message = 'Recurso no encontrado')
    {
        return $this->errorResponse($message, 404);
    }

    /**
     * Respuesta para validación fallida
     */
    protected function validationErrorResponse($errors, $message = 'Error de validación')
    {
        return $this->errorResponse($message, 422, $errors);
    }
}