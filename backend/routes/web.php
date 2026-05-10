<?php

use Illuminate\Support\Facades\Route;

Route::get('/welcome', function () {
    return view('welcome');
});

Route::get("/holamundo", function () {
    return "Hola Mundo";
});

Route::get("/tecnologias", function () {
    return ["JS", "C++"];
});

Route::get("/", function () {
    return view("inicio");
});

Route::get("/nosotros", function () {
    return view("acerca");
});