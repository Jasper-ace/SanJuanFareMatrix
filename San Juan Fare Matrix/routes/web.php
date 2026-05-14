<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

// Serve Flutter app
Route::get('/app/{any?}', function () {
    return response()->file(public_path('app/index.html'));
})->where('any', '.*');
