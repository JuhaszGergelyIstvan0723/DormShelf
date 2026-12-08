<?php
require_once("../../common/php/environment.php");

$args= Util::getArgs();
$conn=new Database("konyvtar");

//Tipusok kiválasztása
$sql="SELECT
          `id`,
          `nev`
      FROM
          `mufajok`
      WHERE
          `tipus_id`=:id;";
$result=$conn->execute($sql,$args);

$conn=null;

Util::setResponse($result);