<?php
require_once("../../common/php/environment.php");
$args=Util::getArgs();

$conn=new Database("konyvtar");

$sql="SELECT
          `id`,
          `nev`,
          `email`,
          `jelszo`,
          `tipus`,
          `kolcsonozhet`
      FROM
          `felhasznalok`
      WHERE
        `email`= :email
      LIMIT 1;";

$result=$conn->execute($sql,$args["email"]);


if(!$result)
  Util::setError("Nincs Ilyen felahsználó");
$result=$result[0];

if(!password_verify($args["password"],$result["jelszo"]))
  Util::setError("Nem jó jelszó!");

$conn=null;
$result=['id'=>$result["id"],
           'nev'=>$result["nev"],
           'email'=>$result["email"],
           'password'=>$result["jelszo"],
           'type'=>$result["tipus"],
           'kolcsonozhet'=>$result["kolcsonozhet"]];

unset($result["password"]);
Auth::set($result);

Util::setResponse($result);