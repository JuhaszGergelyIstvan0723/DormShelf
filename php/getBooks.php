<?php
require_once("../../common/php/environment.php");

$conn=new Database("konyvtar");

$sql="SELECT
          `cim`,
          tipusok.nev AS tipus,
          mufajok.nev AS mufaj,
          SUM(`db`) AS db,
          tipusok.id AS tipus_id,
          `mufaj_id`
      FROM
          `konyvek`
      JOIN mufajok ON mufajok.id = mufaj_id
      JOIN tipusok ON tipusok.id = mufajok.tipus_id
      GROUP BY
          `cim`;";

$result=$conn->execute($sql);
if(!$result){
    Util::setError("Betöltési hiba!");
}

$conn=null;

Util::setResponse($result);