<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Hospital;
use App\Models\Post;
use Illuminate\Http\JsonResponse;

class HomeController extends Controller
{
  public function index(): JsonResponse
{
    $posts = Post::with('user:id,first_name,last_name,blood_type')
                 ->latest()
                 ->get()
                 ->map(function ($post) {
                     return [
                         'id'          => $post->id,
                         'phone'       => $post->phone,
                         'body'        => $post->body,
                         'type'        => $post->type,
                         'blood_group' => $post->blood_group,
                         'user'        => $post->user,
                         'created_at'  => $post->created_at,
                     ];
                 });

    $hospitals = Hospital::all();

    return response()->json([
        'message'   => 'تم جلب البيانات بنجاح',
        'posts'     => $posts,
        'hospitals' => $hospitals,
    ], 200);
}
}