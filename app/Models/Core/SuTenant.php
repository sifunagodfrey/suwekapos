<?php

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class SuTenant extends Model
{
    use HasFactory;

    protected $table = 'su_tenants';

    protected $fillable = [
        'name',
        'slug',
        'domain',
        'status',
        'plan_code',
        'trial_ends_at',
    ];

    protected function casts(): array
    {
        return [
            'trial_ends_at' => 'datetime',
        ];
    }

    // -------------------
    // Users
    // -------------------
    public function users()
    {
        return $this->hasMany(\App\Models\User::class, 'tenant_id');
    }

    // -------------------
    // Stores
    // -------------------
    public function stores()
    {
        return $this->hasMany(SuStore::class, 'tenant_id');
    }
}