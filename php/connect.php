<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "konyvtar";

try {
  $conn = new PDO("mysql:host=$servername;dbname=$dbname",$username,$password);

}catch(PDOException $e){
  echo"Sikertelen kapcsolat:".$e->getMessage();
}
