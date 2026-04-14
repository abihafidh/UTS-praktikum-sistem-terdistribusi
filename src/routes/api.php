<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Models\Item;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/items', function () {
    return response()->json([
        'server' => gethostname(),
        'data' => Item::all()
    ]);
});

Route::post('/items', function (Request $request) {
    $request->validate([
        'name' => 'required|string|max:255',
        'description' => 'nullable|string'
    ]);

    $item = Item::create($request->only(['name', 'description']));

    return response()->json([
        'server' => gethostname(),
        'message' => 'Item created successfully',
        'data' => $item
    ], 201);
});

Route::get('/info', function () {
    return response()->json([
        'server' => gethostname(),
        'message' => 'Hello from server: ' . gethostname(),
        'db' => config('database.default')
    ]);
});
