### Optionally configuring Apache2 as an SSL enabled reverse proxy virtual host (after installing Nunaliit and creating an atlas)

#### Install Apache2

    sudo apt install -y apache2

#### Enable modules

    sudo a2enmod proxy proxy_http reqtimeout rewrite ssl vhost_alias headers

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

