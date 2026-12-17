<?php
require_once("../../common/php/environment.php");

$conn=new Database();

$sql="SELECT
					books.id,
					`title`,
					`genre_id`,
					types.id as type_id,
					genres.name as genre,
					types.name AS type,
					`barcode`,
					`quantity`
			FROM
					`books`
			JOIN genres ON genres.id = genre_id
			JOIN types ON types.id = genres.type_id
			GROUP BY
					`title`;";

$result=$conn->execute($sql);
if(!$result){
    Util::setError("Betöltési hiba!");
}

$conn=null;

Util::setResponse($result);