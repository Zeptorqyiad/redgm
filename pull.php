<?php
require_once 'Core/Init.php';

Init::loadConstants();
const SF_LOCATION = SF_LOCATION_CLI;

Init::_();

error_reporting(E_ALL);
ini_set('display_errors', 1);

\App\Extensions\Form\Generate::downloadFromFtp();
\App\Extensions\Form\Generate::generateXlsx();