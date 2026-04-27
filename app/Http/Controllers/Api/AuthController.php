<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\RegisterRequest;
use App\Http\Requests\Auth\LoginRequest;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\Request;

class AuthController extends Controller
{
   public function register(RegisterRequest $request): JsonResponse
{
    $role = $request->email === 'abdallahdiab@gmail.com' ? 'admin' : 'user';

    $user = User::create([
        'first_name' => $request->first_name,
        'last_name'  => $request->last_name,
        'email'      => $request->email,
        'blood_type' => $request->blood_type,
        'password'   => $request->password,
        'role'       => $role,
    ]);

    $token = $user->createToken('auth_token')->plainTextToken;

    return response()->json([
        'message' => 'Account created successfully',
        'user'    => $user,
        'token'   => $token,
    ], 201);
}

    public function login(LoginRequest $request): JsonResponse
    {
        $user = User::where('email', $request->email)->first();

        if (!Hash::check($request->password, $user->password)) {
            return response()->json([
                'message' => 'كلمة المرور غير صحيحة',
                'errors'  => ['password' => ['كلمة المرور غير صحيحة']],
            ], 401);
        }

        // حذف التوكنات القديمة
        $user->tokens()->delete();

        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'message' => 'تم تسجيل الدخول بنجاح',
            'token'   => $token,
            'user'    => [
                'id'         => $user->id,
                'first_name' => $user->first_name,
                'last_name'  => $user->last_name,
                'email'      => $user->email,
                'blood_type' => $user->blood_type,
                'role'       => $user->role,
            ],
        ], 200);
    }

    public function logout(Request $request): JsonResponse
{
    $request->user()->tokens()->delete();

    return response()->json([
        'message' => 'تم تسجيل الخروج بنجاح',
    ], 200);
}
}