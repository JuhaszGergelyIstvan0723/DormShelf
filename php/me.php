<?php
require_once("../../common/php/environment.php");

if(!Auth::isLoggedIn())
  Util::setError("Nincs bejelentkezve!");

Util::setResponse(Auth::me());