<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class UpdateAdminUsersSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Update existing admin users to have is_admin = true
        $adminEmails = [
            'superadmin@sanjuanfarematrix.com',
            'admin@sanjuanfarematrix.com',
        ];

        foreach ($adminEmails as $email) {
            $user = User::where('email', $email)->first();
            if ($user) {
                $user->update(['is_admin' => true]);
                $this->command->info("Updated {$email} to admin user");
            } else {
                $this->command->warn("User {$email} not found");
            }
        }

        // Also update any user with 'admin' in their email
        $adminUsers = User::where('email', 'like', '%admin%')->get();
        foreach ($adminUsers as $user) {
            if (!$user->is_admin) {
                $user->update(['is_admin' => true]);
                $this->command->info("Updated {$user->email} to admin user");
            }
        }
    }
}
