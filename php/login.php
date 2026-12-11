<?php
require_once("../../common/php/environment.php");
$args=Util::getArgs();

$conn=new Database();

$sql="SELECT
          `id`,
          `name`,
          `email`,
          `password`,
          `type`,
          `membership`
      FROM
          `users`
      WHERE
        `email`= :email
      LIMIT 1;";

$result=$conn->execute($sql,$args["email"]);


if(!$result)
  Util::setError("Nincs Ilyen felahsználó");
$result=$result[0];

if(!password_verify($args["password"],$result["password"]))
  Util::setError("Nem jó jelszó!");

$conn=null;

unset($result["password"]);
Auth::set($result);

Util::setResponse($result);