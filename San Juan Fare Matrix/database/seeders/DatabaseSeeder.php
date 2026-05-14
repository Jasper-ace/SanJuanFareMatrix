<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Only create users, no fare matrix data
        
        // Create admin user
        User::create([
            'full_name' => 'Admin',
            'last_name' => 'User',
            'email' => 'admin@sanjuanfarematrix.com',
            'password' => bcrypt('password'),
            'passenger_type' => 'regular',
        ]);

        // Create sample users
        User::create([
            'full_name' => 'John',
            'last_name' => 'Doe',
            'email' => 'john@example.com',
            'password' => bcrypt('password'),
            'passenger_type' => 'student',
        ]);

        User::create([
            'full_name' => 'Jane',
            'last_name' => 'Smith',
            'email' => 'jane@example.com',
            'password' => bcrypt('password'),
            'passenger_type' => 'senior_citizen',
        ]);
    }
}
