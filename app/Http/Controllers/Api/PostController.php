<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\Post\PostRequest;
use App\Models\Post;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PostController extends Controller
{
public function index(Request $request): JsonResponse
{
    $user  = $request->user();
    $posts = Post::with('user:id,first_name,last_name,blood_type,email')
                 ->where('user_id', $user->id)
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

    return response()->json([
        'message' => 'تم جلب البيانات بنجاح',
        'user'    => [
            'id'         => $user->id,
            'first_name' => $user->first_name,
            'last_name'  => $user->last_name,
            'email'      => $user->email,
            'blood_type' => $user->blood_type,
        ],
        'posts' => $posts,
    ], 200);
}

    // إضافة منشور
    public function store(PostRequest $request): JsonResponse
    {
        $post = Post::create([
            'user_id' => $request->user()->id,
            'phone'   => $request->phone,
            'body'    => $request->body,
            'type'        => $request->type,
            'blood_group' => $request->blood_group,
        ]);

        return response()->json([
            'message' => 'تم إضافة المنشور بنجاح',
            'post'    => $post,
        ], 201);
    }

 public function update(PostRequest $request, int $id): JsonResponse
{
    $post = Post::find($id);

    if (!$post) {
        return response()->json([
            'message' => 'المنشور غير موجود',
        ], 404);
    }

    if ($post->user_id !== $request->user()->id) {
        return response()->json([
            'message' => 'ليس لديك صلاحية تعديل هذا المنشور',
        ], 403);
    }

    $post->phone       = $request->phone       ?? $post->phone;
    $post->body        = $request->body        ?? $post->body;
    $post->type        = $request->type        ?? $post->type;
    $post->blood_group = $request->blood_group ?? $post->blood_group;
    $post->save();

    return response()->json([
        'message' => 'تم تعديل المنشور بنجاح',
        'post'    => $post,
    ], 200);
}

    // حذف منشور
    public function destroy(Request $request, int $id): JsonResponse
    {
        $post = Post::find($id);

        if (!$post) {
            return response()->json([
                'message' => 'المنشور غير موجود',
            ], 404);
        }

        if ($post->user_id !== $request->user()->id) {
            return response()->json([
                'message' => 'ليس لديك صلاحية حذف هذا المنشور',
            ], 403);
        }

        $post->delete();

        return response()->json([
            'message' => 'تم حذف المنشور بنجاح',
        ], 200);
    }
}