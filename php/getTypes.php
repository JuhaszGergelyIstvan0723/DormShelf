<?php
require_once("../../common/php/environment.php");

$conn=new Database("konyvtar");

//Tipusok kiválasztása
$sql="SELECT `id`,`nev` FROM `tipusok`;";
$result=$conn->execute($sql);

$conn=null;

Util::setResponse($result);