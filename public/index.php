
<?php

require_once __DIR__ . '/../vendor/autoload.php';

Flight::route('/', function () {
    echo "<h1>Gestion de livraison à moto</h1>";
    echo "<p>Bienvenue dans notre application !</p>";
});

Flight::start();
