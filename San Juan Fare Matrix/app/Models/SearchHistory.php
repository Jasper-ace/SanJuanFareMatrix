<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SearchHistory extends Model
{
    protected $table = 'search_history';

    protected $fillable = [
        'user_id',
        'origin',
        'destination',
        'fare_amount',
        'passenger_type',
    ];

    protected $casts = [
        'fare_amount' => 'decimal:2',
    ];

    /**
     * Get the user that owns the search history.
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
