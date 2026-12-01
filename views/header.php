<?php /* views/header.php */ ?>
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= e($title ?? 'Конференции.РФ') ?></title>
  <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<header class="site-header">
  <a class="logo" href="/">Конференции.РФ</a>
  <nav>
    <a href="/register.php">Регистрация</a>
    <a href="/login.php">Вход</a>
  </nav>
</header>
<main class="container">
