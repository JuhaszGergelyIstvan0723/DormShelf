<?php
$args = file_get_contents('php://input');
$args = json_decode($args,true);
//$args=["type"=>"getGenre","typeId"=> "1"];

switch ($args["type"]) {
  case "getBooks":
      getBooks();
      break;
  case "getBookDetails":
      // Átadjuk csak az 'id'-t
      getBookDetails($args["id"] ?? null);
      break;
  case "getTypes":
      getTypes();
      break;
  case "getGenre":
      // Átadjuk csak a 'typeId'-t
      getGenre($args["typeId"] ?? null);
      break;
  default:
    echo "Nincs ilyen kérés";
}

function getBooks(){
  require_once("./connect.php");
  try{
    $sql="SELECT
              `konyvek`.`id`,
              `cim`,
              mufajok.nev AS mufaj,
              tipusok.nev AS tipus,
              `db`
          FROM
              `konyvek`
          JOIN mufajok
          ON mufajok.id = mufaj_id

          JOIN tipusok
          ON tipusok.id= mufajok.tipus_id
          GROUP BY `cim`
          ORDER BY `id`;";
    $result= $conn->query($sql);
    $result= $result->fetchAll();
    echo json_encode($result);
    $conn=null;
  }catch(PDOException $e) {
  echo "Hiba: " . $e->getMessage();
  }
  
}

function getBookDetails($id){
  try{
    require_once("./connect.php");
    global $args;
      $sql="SELECT 
                k.id AS id,
                k.cim AS cim,
                k.vonalkod as vonalkod,
                k.db as db,
                m.nev AS mufaj,
                t.nev AS tipus
            FROM konyvek k
            INNER JOIN mufajok m ON k.mufaj_id = m.id
            INNER JOIN tipusok t ON m.tipus_id = t.id
            WHERE k.cim = (SELECT cim FROM konyvek WHERE id = :id);";
  
      $stmt= $conn->prepare($sql);
      $stmt->execute(['id' =>$id]);
      $result = $stmt->fetchAll();
      echo json_encode($result);
      $conn=null;
  }catch(PDOException $e) {
  echo "Hiba: " . $e->getMessage();
  }
}


function getTypes(){
  try{
    require_once("./connect.php");
    $sql="SELECT 
            *
          FROM tipusok";
    $result= $conn->query($sql);
    $result= $result->fetchAll();
    echo json_encode($result); 
    $conn=null;
  }catch(PDOException $e) {
  echo "Hiba: " . $e->getMessage();
  }
}

function getGenre($typeId){
  try{
    require_once("./connect.php");
    global $args;
    $sql="SELECT
              mufajok.id as id,
              mufajok.`nev` as nev
          FROM
              `mufajok`
          JOIN tipusok
          ON tipusok.id=tipus_id
          WHERE
              tipus_id= :typeId ;";
    $stmt= $conn->prepare($sql);
    $stmt->execute(['typeId' =>$typeId]);
    $result = $stmt->fetchAll();
    echo json_encode($result);
    $conn=null;
  }catch(PDOException $e){
    echo "Hiba: " . $e->getMessage();
  }
}