<?php

namespace App\Http\Requests\Admin;

use Illuminate\Foundation\Http\FormRequest;

class HospitalRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'name'       => ['sometimes', 'required', 'string', 'max:255'],
            'location'   => ['sometimes', 'required', 'string', 'max:255'],
            'blood_type' => ['sometimes', 'required', 'string', 'max:3'],
            'bags_count' => ['sometimes', 'required', 'integer', 'min:0'],
        ];
    }
}