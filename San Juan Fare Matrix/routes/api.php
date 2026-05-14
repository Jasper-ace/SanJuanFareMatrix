<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\FareController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

// Public routes
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/forgot-password', [AuthController::class, 'forgotPassword']);

// Public fare routes
Route::get('/fares', [FareController::class, 'index']);
Route::post('/fares/search', [FareController::class, 'search']);
Route::get('/routes', [FareController::class, 'routes']);
Route::post('/calculate-fare', [FareController::class, 'calculateFare']);

// Protected routes
Route::middleware('auth:sanctum')->group(function () {
    // Auth routes
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/profile', [AuthController::class, 'profile']);
    Route::put('/profile', [AuthController::class, 'updateProfile']);
    
    // Fare routes with user context
    Route::post('/fares/discounted', [FareController::class, 'getDiscountedFare']);
    Route::get('/search-history', [FareController::class, 'searchHistory']);
    Route::delete('/search-history', [FareController::class, 'clearSearchHistory']);
});