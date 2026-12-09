<?php
require_once("../../common/php/environment.php");

$args= Util::getArgs();
$conn=new Database();

//Tipusok kiválasztása
$sql="SELECT
					`id`,
					`name`
			FROM
					`genres`
			WHERE
					`type_id`=:id;";
$result=$conn->execute($sql,$args);

$conn=null;

Util::setResponse($result);