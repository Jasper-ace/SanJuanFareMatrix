<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\FareMatrix;
use App\Models\SearchHistory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class FareController extends Controller
{
    /**
     * Get all fares
     */
    public function index()
    {
        $fares = FareMatrix::all();

        return response()->json([
            'success' => true,
            'data' => $fares
        ]);
    }

    /**
     * Search fares by origin and destination
     */
    public function search(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'origin' => 'required|string',
            'destination' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation errors',
                'errors' => $validator->errors()
            ], 422);
        }

        $fare = FareMatrix::where('origin', $request->origin)
            ->where('destination', $request->destination)
            ->first();

        if (!$fare) {
            return response()->json([
                'success' => false,
                'message' => 'Route not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $fare
        ]);
    }

    /**
     * Get discounted fare for authenticated user
     */
    public function getDiscountedFare(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'origin' => 'required|string',
            'destination' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation errors',
                'errors' => $validator->errors()
            ], 422);
        }

        $fare = FareMatrix::where('origin', $request->origin)
            ->where('destination', $request->destination)
            ->first();

        if (!$fare) {
            return response()->json([
                'success' => false,
                'message' => 'Route not found'
            ], 404);
        }

        $user = $request->user();
        $discountedFare = $fare->getFareByType($user->passenger_type);

        // Save to search history
        SearchHistory::create([
            'user_id' => $user->id,
            'origin' => $request->origin,
            'destination' => $request->destination,
            'fare_amount' => $discountedFare,
            'passenger_type' => $user->passenger_type,
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'route' => [
                    'origin' => $fare->origin,
                    'destination' => $fare->destination,
                ],
                'regular_fare' => $fare->regular_fare,
                'discounted_fare' => $discountedFare,
                'passenger_type' => $user->passenger_type,
                'discount_percentage' => $user->getDiscountPercentage() * 100,
            ]
        ]);
    }

    /**
     * Get all routes/destinations
     */
    public function routes()
    {
        $routes = FareMatrix::select('origin', 'destination')->get();

        $origins = $routes->pluck('origin')->unique()->values();
        $destinations = $routes->pluck('destination')->unique()->values();

        return response()->json([
            'success' => true,
            'data' => [
                'origins' => $origins,
                'destinations' => $destinations,
                'routes' => $routes
            ]
        ]);
    }

    /**
     * Get user's search history
     */
    public function searchHistory(Request $request)
    {
        $history = SearchHistory::where('user_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->limit(20)
            ->get();

        return response()->json([
            'success' => true,
            'data' => $history
        ]);
    }

    /**
     * Calculate fare with discount (utility endpoint)
     */
    public function calculateFare(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'regular_fare' => 'required|numeric|min:0',
            'passenger_type' => 'required|in:regular,student,senior_citizen,pwd',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation errors',
                'errors' => $validator->errors()
            ], 422);
        }

        $regularFare = $request->regular_fare;
        $passengerType = $request->passenger_type;
        $discountedFare = FareMatrix::calculateDiscountedFare($regularFare, $passengerType);

        $discountPercentage = match($passengerType) {
            'student', 'senior_citizen', 'pwd' => 20,
            default => 0,
        };

        return response()->json([
            'success' => true,
            'data' => [
                'regular_fare' => $regularFare,
                'discounted_fare' => $discountedFare,
                'passenger_type' => $passengerType,
                'discount_percentage' => $discountPercentage,
                'savings' => $regularFare - $discountedFare,
            ]
        ]);
    }

    /**
     * Clear user's search history
     */
    public function clearSearchHistory(Request $request)
    {
        $deletedCount = SearchHistory::where('user_id', $request->user()->id)->delete();

        return response()->json([
            'success' => true,
            'message' => "Cleared {$deletedCount} search history records",
            'data' => [
                'deleted_count' => $deletedCount
            ]
        ]);
    }
}
