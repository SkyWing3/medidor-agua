<?php

namespace App\Http\Controllers;


use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
    public function funLogin(Request $request) {
        $credenciales = $request->validate([
            "email" => "required|email|min:5|max:250",
            "password" => "required"
        ]);

        // Verificar y autenticar
        if (!Auth::attempt($credenciales)) {
            return response()->json(
                [
                    "message" => "Credenciales inválidas"
                ],
                401
            );
        }

        $token = $request->user()->createToken("Token Auth")->plainTextToken;

        return response()->json(
            [
                "access_token" => $token,
                "usuario" => $request->user()
            ]
        );
    }

    public function funRegistro(Request $request) {
        // Validar datos
        $request->validate([
            "name" => "required",
            "email" => "required|email|unique:users",
            "password" => "required"
        ]);

        // Guardar usuario
        $user = new User();
        $user->name = $request->name;
        $user->email = $request->email;
        $user->password = bcrypt($request->password);
        $user->save();

        return response()->json(
            [
                "message" => "Usuario registrado correctamente",
            ],
            201
        );
    }

    public function funPerfil(Request $request) {
        return response()->json(
            [
                "usuario" => $request->user()
            ]
        );
    }

    public function funSalir(Request $request) {
        $request->user()->tokens()->delete();
        return response()->json(
            [
                "message" => "Sesión cerrada correctamente"
            ]
        );
    }
}