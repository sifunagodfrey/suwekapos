<?php

namespace App\Models\Auth;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class SuRole extends Model
{
    use HasFactory;

    // -------------------
    // Table
    // -------------------
    protected $table = 'su_roles';

    protected $primaryKey = 'id';

    // -------------------
    // Fillable
    // -------------------
    protected $fillable = [
        'tenant_id',
        'name',
        'slug',
        'guard_name',
        'description',
        'is_system',
    ];

    // -------------------
    // Casts
    // -------------------
    protected function casts(): array
    {
        return [
            'is_system' => 'boolean',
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
    // Permissions (Many-to-Many)
    // -------------------
    public function permissions()
    {
        return $this->belongsToMany(
            SuPermission::class,
            'su_role_has_permissions',
            'role_id',
            'permission_id'
        );
    }

    // -------------------
    // Users (Polymorphic)
    // -------------------
    public function users()
    {
        return $this->morphedByMany(
            \App\Models\User::class,
            'model',
            'su_model_has_roles',
            'role_id',
            'model_id'
        );
    }

    /*
    |--------------------------------------------------------------------------
    | Helper Methods
    |--------------------------------------------------------------------------
    */

    public function givePermissionTo($permission): void
    {
        if (is_string($permission)) {
            $permission = SuPermission::where('slug', $permission)->first();
        }

        if ($permission) {
            $this->permissions()->syncWithoutDetaching([$permission->id]);
        }
    }

    public function revokePermission($permission): void
    {
        if (is_string($permission)) {
            $permission = SuPermission::where('slug', $permission)->first();
        }

        if ($permission) {
            $this->permissions()->detach($permission->id);
        }
    }

    public function hasPermission(string $permission): bool
    {
        return $this->permissions()
            ->where('slug', $permission)
            ->exists();
    }
}