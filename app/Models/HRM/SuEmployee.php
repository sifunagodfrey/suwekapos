<?php

namespace App\Models\HRM;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class SuEmployee extends Model
{
    use HasFactory;

    protected $table = 'su_employees';

    protected $fillable = [
        'tenant_id',
        'store_id',
        'department_id',
        'designation_id',
        'shift_id',
        'name',
        'email',
        'phone',
        'salary',
        'hire_date',
        'status',
    ];

    protected function casts(): array
    {
        return [
            'hire_date' => 'date',
            'salary'    => 'decimal:2',
        ];
    }

    // -------------------
    // User Account
    // -------------------
    public function user()
    {
        return $this->hasOne(\App\Models\User::class, 'employee_id');
    }
}