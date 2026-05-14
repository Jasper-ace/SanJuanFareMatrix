<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class FareMatrix extends Model
{
    protected $table = 'fare_matrix';

    protected $fillable = [
        'origin',
        'destination',
        'regular_fare',
        'student_fare',
        'senior_fare',
        'pwd_fare',
    ];

    protected $casts = [
        'regular_fare' => 'decimal:2',
        'student_fare' => 'decimal:2',
        'senior_fare' => 'decimal:2',
        'pwd_fare' => 'decimal:2',
    ];

    /**
     * Get fare based on passenger type.
     */
    public function getFareByType(string $passengerType): float
    {
        return match($passengerType) {
            'student' => $this->student_fare,
            'senior_citizen' => $this->senior_fare,
            'pwd' => $this->pwd_fare,
            default => $this->regular_fare,
        };
    }

    /**
     * Calculate discounted fare from regular fare.
     */
    public static function calculateDiscountedFare(float $regularFare, string $passengerType): float
    {
        $discount = match($passengerType) {
            'student', 'senior_citizen', 'pwd' => 0.20,
            default => 0.00,
        };

        return $regularFare * (1 - $discount);
    }
}
