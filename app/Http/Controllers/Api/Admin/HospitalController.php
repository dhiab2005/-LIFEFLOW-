<?php

namespace App\Http\Controllers\Api\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\Admin\HospitalRequest;
use App\Models\Hospital;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class HospitalController extends Controller
{
    // عرض مستشفيات الادمن فقط
    public function index(Request $request): JsonResponse
    {
        $hospitals = Hospital::where('admin_id', $request->user()->id)->get();

        return response()->json([
            'message'   => 'تم جلب المستشفيات بنجاح',
            'hospitals' => $hospitals,
        ], 200);
    }

    // إضافة مستشفى
    public function store(HospitalRequest $request): JsonResponse
    {
        $hospital = Hospital::create([
            'admin_id'   => $request->user()->id,
            'name'       => $request->name,
            'location'   => $request->location,
            'blood_type' => $request->blood_type,
            'bags_count' => $request->bags_count,
        ]);

        return response()->json([
            'message'  => 'تم إضافة المستشفى بنجاح',
            'hospital' => $hospital,
        ], 201);
    }

    // تعديل مستشفى
    public function update(HospitalRequest $request, int $id): JsonResponse
    {
        $hospital = Hospital::where('id', $id)
                            ->where('admin_id', $request->user()->id)
                            ->first();

        if (!$hospital) {
            return response()->json([
                'message' => 'المستشفى غير موجود أو ليس لديك صلاحية تعديله',
            ], 403);
        }

        $hospital->name       = $request->name       ?? $hospital->name;
        $hospital->location   = $request->location   ?? $hospital->location;
        $hospital->blood_type = $request->blood_type ?? $hospital->blood_type;
        $hospital->bags_count = $request->bags_count ?? $hospital->bags_count;

        $hospital->save();

        return response()->json([
            'message'  => 'تم تعديل المستشفى بنجاح',
            'hospital' => $hospital,
        ], 200);
    }

    // حذف مستشفى
    public function destroy(Request $request, int $id): JsonResponse
    {
        $hospital = Hospital::where('id', $id)
                            ->where('admin_id', $request->user()->id)
                            ->first();

        if (!$hospital) {
            return response()->json([
                'message' => 'المستشفى غير موجود أو ليس لديك صلاحية حذفه',
            ], 403);
        }

        $hospital->delete();

        return response()->json([
            'message' => 'تم حذف المستشفى بنجاح',
        ], 200);
    }
}