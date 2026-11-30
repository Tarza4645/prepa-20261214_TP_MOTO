<?php
function dbconnect()
{
    static $connect = null;
    if ($connect === null) {
        $host = '127.0.0.1';
        $user = 'moto_user';
        $pass = 'motdepasse';
        $db   = 'TP_MOTO';

        mysqli_report(MYSQLI_REPORT_OFF);
        $connect = mysqli_connect($host, $user, $pass, $db);

        if (!$connect) {
            die('Erreur de connexion à la base de données : ' . mysqli_connect_error());
        }
        mysqli_set_charset($connect, 'utf8mb4');
    }
    return $connect;
}
