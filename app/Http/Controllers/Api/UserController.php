<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Traits\ApiResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    use ApiResponse;

    public function index()
    {
        $users = User::all();
        return $this->successResponse($users);
    }

    public function store(Request $request)
    {
        if (User::where('USU_USU', $request->usu_usu)->exists()) {
            return $this->errorResponse('El nombre de usuario ya existe');
        }
        $user = new User();
        $user->NOM_USU = $request->NOM_USU;
        $user->PAT_USU = $request->PAT_USU;
        $user->MAT_USU = $request->MAT_USU;
        $user->USU_USU = $request->USU_USU;
        $user->password = Hash::make($request->password);
        $user->save();
        return $this->successResponse($user, 'Usuario creado exitosamente', 201);
    }

    public function show(Request $request)
    {
        $user = User::find($request->ID_USU);
        if (!$user) {
            return $this->errorResponse('Usuario no encontrado');
        }
        return $this->successResponse($user);
    }

    public function update(Request $request)
    {
        $user = User::find($request->ID_USU);
        if (!$user) {
            return $this->errorResponse('Usuario no encontrado');
        }
        $user->NOM_USU = $request->NOM_USU;
        $user->PAT_USU = $request->PAT_USU;
        $user->MAT_USU = $request->MAT_USU;
        $user->USU_USU = $request->USU_USU;
        if ($request->password) {
            $user->password = Hash::make($request->password);
        }
        $user->save();
        return $this->successResponse($user, 'Usuario actualizado exitosamente');
    }

    public function delete(Request $request)
    {
        $user = User::find($request->ID_USU);
        if (!$user) {
            return $this->errorResponse('Usuario no encontrado');
        }
        $user->delete();
        return $this->successResponse(null, 'Usuario eliminado exitosamente');
    }
}
