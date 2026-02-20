<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Database\Eloquent\Builder;

class User extends Authenticatable
{
    // -------------------
    // Traits
    // -------------------
    use HasFactory, Notifiable, SoftDeletes;

    // -------------------
    // Table Name
    // -------------------
    protected $table = 'su_users';

    protected $primaryKey = 'id';

    // -------------------
    // Mass Assignable Fields
    // -------------------
    protected $fillable = [
        'tenant_id',
        'store_id',
        'employee_id',
        'name',
        'email',
        'phone',
        'password',
        'status',
    ];

    // -------------------
    // Hidden Fields
    // -------------------
    protected $hidden = [
        'password',
        'remember_token',
    ];

    // -------------------
    // Casts
    // -------------------
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'last_login_at'     => 'datetime',
            'password'          => 'hashed',
            'deleted_at'        => 'datetime',
        ];
    }

    /*
    |--------------------------------------------------------------------------
    | Relationships
    |--------------------------------------------------------------------------
    */

    // -------------------
    // Tenant
    // -------------------
    public function tenant()
    {
        return $this->belongsTo(
            \App\Models\Core\SuTenant::class,
            'tenant_id'
        );
    }

    // -------------------
    // Store
    // -------------------
    public function store()
    {
        return $this->belongsTo(
            \App\Models\Core\SuStore::class,
            'store_id'
        );
    }

    // -------------------
    // Employee
    // -------------------
    public function employee()
    {
        return $this->belongsTo(
            \App\Models\HRM\SuEmployee::class,
            'employee_id'
        );
    }

    /*
    |--------------------------------------------------------------------------
    | RBAC Relationships (Scalable)
    |--------------------------------------------------------------------------
    */

    // Roles (Many-to-Many Polymorphic)
    public function roles()
    {
        return $this->morphToMany(
            \App\Models\Auth\SuRole::class,
            'model',
            'su_model_has_roles',
            'model_id',
            'role_id'
        );
    }

    // Permissions (Direct Permissions)
    public function permissions()
    {
        return $this->morphToMany(
            \App\Models\Auth\SuPermission::class,
            'model',
            'su_model_has_permissions',
            'model_id',
            'permission_id'
        );
    }

    /*
    |--------------------------------------------------------------------------
    | RBAC Helper Methods
    |--------------------------------------------------------------------------
    */

    public function hasRole(string $role): bool
    {
        return $this->roles()
            ->where('slug', $role)
            ->exists();
    }

    public function hasPermission(string $permission): bool
    {
        // Direct permission
        if ($this->permissions()->where('slug', $permission)->exists()) {
            return true;
        }

        // Via role
        return $this->roles()
            ->whereHas('permissions', function ($query) use ($permission) {
                $query->where('slug', $permission);
            })
            ->exists();
    }

    /*
    |--------------------------------------------------------------------------
    | Scopes
    |--------------------------------------------------------------------------
    */

    public function scopeActive(Builder $query): Builder
    {
        return $query->where('status', 'active');
    }

    public function scopeForTenant(Builder $query, $tenantId): Builder
    {
        return $query->where('tenant_id', $tenantId);
    }

    /*
    |--------------------------------------------------------------------------
    | Utility Methods
    |--------------------------------------------------------------------------
    */

    public function isActive(): bool
    {
        return $this->status === 'active';
    }

    public function isSuperAdmin(): bool
    {
        return $this->hasRole('super-admin');
    }
}