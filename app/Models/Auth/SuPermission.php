<?php

namespace App\Models\Auth;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class SuPermission extends Model
{
    use HasFactory;

    // -------------------
    // Table
    // -------------------
    protected $table = 'su_permissions';

    protected $primaryKey = 'id';

    // -------------------
    // Fillable
    // -------------------
    protected $fillable = [
        'tenant_id',
        'name',
        'slug',
        'module',
        'action',
        'guard_name',
        'description',
    ];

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
    // Roles (Many-to-Many)
    // -------------------
    public function roles()
    {
        return $this->belongsToMany(
            SuRole::class,
            'su_role_has_permissions',
            'permission_id',
            'role_id'
        );
    }

    // -------------------
    // Users (Direct Permissions)
    // -------------------
    public function users()
    {
        return $this->morphedByMany(
            \App\Models\User::class,
            'model',
            'su_model_has_permissions',
            'permission_id',
            'model_id'
        );
    }
}