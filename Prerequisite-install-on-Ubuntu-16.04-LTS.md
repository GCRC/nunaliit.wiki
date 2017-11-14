**Please note**: Things can change and these instructions may no longer be applicable. If something isn't working, please consult the official documentation for the respective component to find the latest/greatest way of installing.

Before starting, make sure your repositories and system are up to date:

    sudo apt-get update
    sudo apt-get dist-upgrade

And consider rebooting if core libraries or kernel updates were part of the updates:

    sudo reboot

#### Installing Headless Java JRE on Ubuntu 16.04

    sudo apt-get install -y openjdk-8-jre-headless

#### Installing Couch DB on Ubuntu 16.04

    sudo apt-get install -y couchdb

You must then set **bind_address = 0.0.0.0** in _/etc/couchdb/local.ini_ and restart couchdb:

    sudo systemctl restart couchdb

Lastly, you must then enable the couchdb admin account by accessing the couchdb web interface (called Futon) by pointing your web browser at your server URL (e.g. http://example.com:5984/_utils/ ) and click the link in the bottom right to create the admin user and set its password. Make a note of these details as you will need them when creating a Nunaliit atlas later.

#### Installing ImageMagick on Ubuntu 16.04</a></h3>

    sudo apt-get install -y imagemagick

#### Installing ffmpeg and extras on Ubuntu 16.04

    sudo apt-get install -y ffmpeg libav-tools ubuntu-restricted-extras libavcodec-extra

#### Fixing Magic File on Ubuntu 16.04

Edit the file _/etc/magic_ and append the following lines to it:

    4       string          ftyp            ISO Media
    >8      string          MSNV            \b, MPEG v4 system, version 2
    !:mime  video/mp4
    >8      string          isom            \b, MP4 Base Media v1
    !:mime  video/mp4
    >8      string/b        qt              video/quicktime
    !:mime  video/quicktime
    >8      string          3gp4             \b, Apple iTunes ALAC/AAC-LC (.M4A) Audio
    !:mime  audio/x-m4a

    #MP3 with ID3 tag
    0       string      ID3     audio/mpeg
    !:mime  audio/mpeg
    
There are situations where the file _/etc/magic_ does not exist. If this is the case and that errors
are encountered after the file _/etc/magic_ is created, store the content shown above to
_/usr/share/misc/magic/nunaliit_


### Optionally configuring Apache2 as a reverse proxy virtual host (after installing Nunaliit and creating an atlas)

#### Install Apache2

    sudo apt-get install -y apache2

#### Enable modules

    sudo ln -s /etc/apache2/mods-available/proxy.conf /etc/apache2/mods-enabled/
    sudo ln -s /etc/apache2/mods-available/proxy.load /etc/apache2/mods-enabled/
    sudo ln -s /etc/apache2/mods-available/proxy_http.load /etc/apache2/mods-enabled/
    sudo ln -s /etc/apache2/mods-available/reqtimeout.conf /etc/apache2/mods-enabled/
    sudo ln -s /etc/apache2/mods-available/reqtimeout.load /etc/apache2/mods-enabled/
    sudo ln -s /etc/apache2/mods-available/vhost_alias.load /etc/apache2/mods-enabled/

Create a virtual host definition file in _/etc/apache2/sites-available_ (make sure it looks something like _001-example.conf_) and add something like the following to it (adjust for your atlas hostname, nunaliit port, directory path, etc.):

    <VirtualHost *:80>
        ServerAdmin admin@example.com
        ServerName example.com

        ErrorLog /home/nunaliit/example/apache_logs/error.log
        LogLevel warn
        CustomLog /home/nunaliit/example/apache_logs/access.log combined

        ProxyRequests Off

        <Proxy *>
                Order deny,allow
                Allow from all
        </Proxy>

        ProxyPass / http://127.0.0.1:8080/
        ProxyPassReverse / http://127.0.0.1:8080/
    </VirtualHost>

#### Link to sites-enabled

    ln -s /etc/apache2/sites-available/001-example.conf /etc/apache2/sites-enabled

#### Create logs directory specified above

    sudo mkdir /home/nunaliit/example/apache_logs

#### Restart Apache2

    sudo systemctl restart apache2

#### Optional Note:
In order to put a site behind Apache basic authentication, you will need to do a couple additional things.
Add mod_headers:

    sudo ln -s /etc/apache2/mods-available/headers.load /etc/apache2/mods-enabled/

Add directives to your apache config file similar to the following. See the apache httpd docs for more info.

    <Location />
       AuthName "Example Atlas"
       AuthType Basic
       AuthUserFile /home/nunaliit/atlas.example/htaccess
       Require valid-user
    </Location>
    RequestHeader unset Authorization

### Optionally configuring NGINX as a reverse proxy virtual host (after installing Nunaliit and creating an atlas)

#### Install NGINX

    sudo apt-get install -y nginx

#### Create the proxy configuration

Create a configuration definition file in _/etc/nginx/sites-available/_ (make sure it looks something like _001-example.io_) and add something like the following to it (adjust for your atlas hostname, nunaliit port, directory path, etc.):

    server {
      listen 80 default_server;
    
      location / {
        proxy_pass http://127.0.0.1:8080;
      }
    }

Note that this file can also be placed in _/etc/nginx/conf.d/_ and named sometime like _001-example.conf_. If this pattern is followed no link need be created (the step after this one).

See the NGINX docs for more info: https://www.nginx.com/resources/admin-guide/reverse-proxy/

#### Link to sites-enabled

    ln -s /etc/nginx/sites-available/001-example.io /etc/nginx/sites-enabled

#### Test the config

    sudo service nginx configtest

#### Restart NGINX

    sudo service nginx reload

#### Optional Note:
In order to put a site behind NGINX basic authentication, you will need to do a couple additional things.

Create an htaccess password file.

Add directives to your nginx config file similar to the following.

    server {
      listen 80 default_server;
    
      location / {
        proxy_pass http://127.0.0.1:8080;
        auth_basic "Restricted";
        auth_basic_user_file /etc/nginx/htpasswd;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header Authorization "";
        add_header X-Auth-CouchDB-UserName $remote_user;
      }
    }

See the NGINX basic auth doc for more info: https://www.nginx.com/resources/admin-guide/restricting-access-auth-basic/
