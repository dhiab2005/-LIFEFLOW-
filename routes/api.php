<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\Admin\AdminUserController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\Admin\HospitalController;
use App\Http\Controllers\Api\PostController;
use App\Http\Controllers\Api\HomeController;


Route::post('/register', [AuthController::class, 'register']);
Route::post('/login',    [AuthController::class, 'login']);
Route::middleware('auth:sanctum')->post('/logout', [AuthController::class, 'logout']);

Route::middleware(['auth:sanctum', 'isAdmin'])->group(function () {

    // إدارة المسؤولين
    Route::get('/admins',         [AdminUserController::class, 'index']);
    Route::post('/admins',        [AdminUserController::class, 'store']);
    Route::put('/admins/{id}',    [AdminUserController::class, 'update']);
    Route::delete('/admins/{id}', [AdminUserController::class, 'destroy']);

       // إدارة المستشفيات
    Route::get('/hospitals',         [HospitalController::class, 'index']);
    Route::post('/hospitals',        [HospitalController::class, 'store']);
    Route::put('/hospitals/{id}',    [HospitalController::class, 'update']);
    Route::delete('/hospitals/{id}', [HospitalController::class, 'destroy']);
}
);




Route::middleware('auth:sanctum')->get('/home', [HomeController::class, 'index']);

// Posts Routes
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/posts',         [PostController::class, 'index']);
    Route::post('/posts',        [PostController::class, 'store']);
    Route::put('/posts/{id}',    [PostController::class, 'update']);
    Route::delete('/posts/{id}', [PostController::class, 'destroy']);
});