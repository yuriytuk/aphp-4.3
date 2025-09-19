<?php

    require_once('autoload.php');

    try {
        $pdo = new PDO('mysql:host=localhost;dbname=your_database;charset=utf8', 'username', 'password');
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

        $shopWrapper = new Shop($pdo);
        $clientWrapper = new Client($pdo);
        $productWrapper = new Product($pdo);
        $ordersWrapper = new Orders($pdo);
        $orderProductWrapper = new OrderProduct($pdo);

        $newShop = $shopWrapper->insert(
            ['name', 'address'],
            ['Ozon', 'ул. Вавилова, 4, Москва']
        );
        print_r($newShop);
        echo PHP_EOL;

        $updatedClient = $clientWrapper->update(1, [
            'name' => 'Иванов Иван Иванович',
            'phone' => '+7(916)999-99-99'
        ]);
        print_r($updatedClient);

        $product = $productWrapper->find(3);
        print_r($product);
        echo PHP_EOL;

        $deleteResult = $ordersWrapper->delete($newShop['id']);
        echo "Удаление: " . ($deleteResult ? 'Успешно' : 'Ошибка') . "\n";
        echo PHP_EOL;

    } catch (PDOException $e) {
        echo "Ошибка подключения к базе данных: " . $e->getMessage() . PHP_EOL;
    } catch (Exception $e) {
        echo $e->getMessage() . PHP_EOL;
    }