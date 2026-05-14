<?php

namespace Database\Seeders;

use App\Models\FareMatrix;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class FareMatrixSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $routes = [
            [
                'origin' => 'San Juan',
                'destination' => 'San Fernando',
                'regular_fare' => 25.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Bauang',
                'regular_fare' => 15.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Balaoan',
                'regular_fare' => 35.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Urbiztondo',
                'regular_fare' => 20.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Agoo',
                'regular_fare' => 18.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Aringay',
                'regular_fare' => 22.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Caba',
                'regular_fare' => 12.00,
            ],
            [
                'origin' => 'San Juan',
                'destination' => 'Tubao',
                'regular_fare' => 30.00,
            ],
        ];

        foreach ($routes as $route) {
            $regularFare = $route['regular_fare'];
            
            FareMatrix::create([
                'origin' => $route['origin'],
                'destination' => $route['destination'],
                'regular_fare' => $regularFare,
                'student_fare' => $regularFare * 0.8, // 20% discount
                'senior_fare' => $regularFare * 0.8, // 20% discount
                'pwd_fare' => $regularFare * 0.8, // 20% discount
            ]);
        }
    }
}
