Diagnostic Technical guide
==========================

This document describes each step you have to go through in order to get
an operational Diagnostic application running.

Components
----------

### PHP

Install **php7.0** and following extensions :

    * *libapache2-mod-php7.0*
    * *php7.0-mcrypt*
    * *php7.0-mysql*
    * *php7.0-zip*
    * *php-xml*

### APACHE

Install **apache2** and enable following modules :

    * *rewrite*

### COMPOSER

Install **composer** and use it in the root directory to download all
dependencies listed in **composer.json**

### MYSQL

Install **mysql-server** and execute **db\_initialization.sql** script
on database, which can be found in **ROOT\_DIRECTORY/scripts** folder.

Duplicate **ROOT\_DIRECTORY/config/autoload/global.php.dist** as
**global.php** and fill in **DB\_NAME** & **DB\_HOST** fields :

    'dsn'  => 'mysql:dbname=%%DB_NAME%%;host=%%DB_HOST%%'

Duplicate **ROOT\_DIRECTORY/config/autoload/local.php.dist** as
**local.php** and fill in **DB\_USER** & **DB\_PASSWORD** fields :

    'username' => '%%DB_USER%%',
    'password' => '%%DB_PASSWORD%%'

*\_*

### Setting up

Set up a virtual host that will point to the **public/index.php**
application document root.

Your configuration file should look like this :

    <VirtualHost *:80>
        ServerName %SERVER_NAME%
        DocumentRoot %ROOT_DIRECTORY%
        <Directory %ROOT_DIRECTORY%>
            DirectoryIndex index.php
            AllowOverride All
            Order allow,deny
            Allow from all
            <IfModule mod_authz_core.c>
            Require all granted
            </IfModule>
        </Directory>
    </VirtualHost>

In addition to that, you may need to edit your **hosts** file.

### Accessing the application

You can access the application by opening your favorite web browser (we
recommend using **Chrome** though) and type `http://%SERVER_NAME%`

Default credentials are :

    `Login : "diagnostic@cases.lu"`

    `Password : "Diagnostic1!"`

*\_*

Troubleshoot
------------

### - Language

\#TODO not right placeholder Diagnostic application is available in both
french and english. Find the **%%LANG%%** field in

    /ROOT_DIRECTORY/module/Diagnostic/config/module.config.php

and replace by either **"en\_EN"** or **"fr\_FR"**

### - 403 Forbidden

You may have cloned the repository outside the casual `/var/www/`
directory and then change group owner of the directory. Set up adequate
access rights by using :

    sudo chgrp -R www-data ../ROOT_DIRECTORY
    sudo chmod 2750 ../ROOT_DIRECTORY
    sudo chmod 2770 ../ROOT_DIRECTORY/data

### - Accessing the application from host

If you try to access the application over the network, just set up your
virtual host accordingly and don’t forget to disable default web
application by using :

    sudo a2dissite 000-default.conf
