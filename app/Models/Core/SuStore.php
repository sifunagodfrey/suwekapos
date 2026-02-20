<?php

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class SuStore extends Model
{
    use HasFactory;

    protected $table = 'su_stores';

    protected $fillable = [
        'tenant_id',
        'name',
        'code',
        'phone',
        'email',
        'address',
        'city',
        'country',
        'is_default',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'is_default' => 'boolean',
            'is_active'  => 'boolean',
        ];
    }

    // -------------------
    // Tenant
    // -------------------
    public function tenant()
    {
        return $this->belongsTo(SuTenant::class, 'tenant_id');
    }

    // -------------------
    // Users
    // -------------------
    public function users()
    {
        return $this->hasMany(\App\Models\User::class, 'store_id');
    }
}