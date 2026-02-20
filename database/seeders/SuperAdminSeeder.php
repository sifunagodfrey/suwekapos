<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Models\Auth\SuRole;
use App\Models\Auth\SuPermission;

class SuperAdminSeeder extends Seeder
{
    public function run(): void
    {
        /*
        |--------------------------------------------------------------------------
        | 1. Create Super Admin Role
        |--------------------------------------------------------------------------
        */

        $role = SuRole::firstOrCreate(
            ['slug' => 'super-admin'],
            [
                'name'        => 'Super Admin',
                'guard_name'  => 'web',
                'description' => 'System Super Administrator',
                'is_system'   => true,
            ]
        );

        /*
        |--------------------------------------------------------------------------
        | 2. Create Super Admin User
        |--------------------------------------------------------------------------
        */

        $user = User::firstOrCreate(
            ['email' => 'sifuna.godfreyw@gmail.com'],
            [
                'tenant_id'  => null,
                'store_id'   => null,
                'employee_id'=> null,
                'name'       => 'Sifuna Godfrey',
                'phone'      => null,
                'password'   => Hash::make('sifuna.godfreyw@gmail.com'),
                'status'     => 'active',
            ]
        );

        /*
        |--------------------------------------------------------------------------
        | 3. Assign Role to User
        |--------------------------------------------------------------------------
        */

        $user->roles()->syncWithoutDetaching([$role->id]);

        /*
        |--------------------------------------------------------------------------
        | 4. Give All Permissions to Super Admin
        |--------------------------------------------------------------------------
        */

        $permissions = SuPermission::all();

        foreach ($permissions as $permission) {
            $role->permissions()->syncWithoutDetaching([$permission->id]);
        }
    }
}