<?php

namespace App\Http\Controllers\Api\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Hash;
use App\Http\Requests\Admin\AdminUserRequest;

class AdminUserController extends Controller
{
    // عرض كل المسؤولين
    public function index(): JsonResponse
    {
        $admins = User::where('role', 'admin')->get();

        return response()->json([
            'message' => 'تم جلب المسؤولين بنجاح',
            'admins'  => $admins,
        ], 200);
    }

  

  

// إضافة مسؤول
public function store(AdminUserRequest $request): JsonResponse
{
    $admin = User::create([
        'first_name' => $request->first_name,
        'last_name'  => $request->last_name,
        'email'      => $request->email,
        'blood_type' => $request->blood_type,
        'password'   => Hash::make($request->password),
        'role'       => 'admin',
    ]);

    return response()->json([
        'message' => 'تم إضافة المسؤول بنجاح',
        'admin'   => $admin,
    ], 201);
}

// تعديل مسؤول
public function update(AdminUserRequest $request, int $id): JsonResponse
{
    $admin = User::where('id', $id)
                 ->where('role', 'admin')
                 ->first();

    if (!$admin) {
        return response()->json([
            'message' => 'المسؤول غير موجود',
        ], 404);
    }

    $admin->first_name = $request->first_name ?? $admin->first_name;
    $admin->last_name  = $request->last_name  ?? $admin->last_name;
    $admin->email      = $request->email      ?? $admin->email;
    $admin->blood_type = $request->blood_type ?? $admin->blood_type;

    if ($request->filled('password')) {
        $admin->password = Hash::make($request->password);
    }

    $admin->save();

    return response()->json([
        'message' => 'تم تعديل بيانات المسؤول بنجاح',
        'admin'   => $admin,
    ], 200);
}

   

public function destroy(int $id): JsonResponse
{
    $admin = User::where('id', $id)
                 ->where('role', 'admin')
                 ->first();

    if (!$admin) {
        return response()->json([
            'message' => 'المسؤول غير موجود',
        ], 404);
    }

    if ($admin->email === 'abdallahdiab@gmail.com') {
        return response()->json([
            'message' => 'لا يمكن حذف المسؤول الرئيسي',
        ], 403);
    }

    $admin->delete();

    return response()->json([
        'message' => 'تم حذف المسؤول بنجاح',
    ], 200);
}
}