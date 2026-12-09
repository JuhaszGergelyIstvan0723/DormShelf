<?php
require_once("../../common/php/environment.php");

$conn=new Database();

//Tipusok kiválasztása
$sql="SELECT `id`, `name` FROM `types`";
$result=$conn->execute($sql);

$conn=null;

Util::setResponse($result);