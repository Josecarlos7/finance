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
        $user->NOM_USU = $request->nom_usu;
        $user->PAT_USU = $request->pat_usu;
        $user->MAT_USU = $request->mat_usu;
        $user->USU_USU = $request->usu_usu;
        $user->password = Hash::make($request->password);
        $user->save();
        return $this->successResponse($user, 'Usuario creado exitosamente', 201);
    }

    public function show(Request $request)
    {
        $user = User::find($request->id_usu);
        if (!$user) {
            return $this->errorResponse('Usuario no encontrado');
        }
        return $this->successResponse($user);
    }

    public function update(Request $request)
    {
        //
    }

    public function destroy(Request $request)
    {
        //
    }
}
