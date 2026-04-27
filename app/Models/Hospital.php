<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Hospital extends Model
{
    protected $fillable = [
        'admin_id',
        'name',
        'location',
        'blood_type',
        'bags_count',
    ];

    public function admin()
    {
        return $this->belongsTo(User::class, 'admin_id');
    }
}