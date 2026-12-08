<?php
require_once("../../common/php/environment.php");

$args= Util::getArgs();
$conn= new Database("konyvtar");

$args["password"]=password_hash($args["password"],PASSWORD_DEFAULT);

$sql = "INSERT INTO `felhasznalok`(
            `nev`,
            `email`,
            `jelszo`
        )
        VALUES(
            :name,
            :email,
            :password
        )";

$result= $conn->execute($sql,$args);
$conn=null;
$result["affectedRows"]?Util::setResponse("Sikeres regisztráció!"):Util::setError("Sikertelen regisztráció!");