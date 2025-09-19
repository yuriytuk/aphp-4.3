<?php
    function phpFile($className) {
        $filename = $className . ".php";
        require_once ($filename);
    }

    spl_autoload_register('phpFile');