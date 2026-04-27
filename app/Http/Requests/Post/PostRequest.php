<?php

namespace App\Http\Requests\Post;

use Illuminate\Foundation\Http\FormRequest;

class PostRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
       return [
        'phone'       => ['required', 'string', 'max:20'],
        'body'        => ['required', 'string'],
        'type'        => ['required', 'in:donor,recipient'], // التأكد من القيمة المرسلة
        'blood_group' => ['required', 'string'],
    ];
    }
}