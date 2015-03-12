<h3><a name="optional_apache">Optionally configuring Apache2 as a reverse proxy virtual host</a></h3>
<p>Install Apache2</p>

<pre>
sudo apt-get install -y apache2
</pre>

<p>Enable modules</p>

<pre>
sudo ln -s /etc/apache2/mods-available/proxy.conf /etc/apache2/mods-enabled/
sudo ln -s /etc/apache2/mods-available/proxy.load /etc/apache2/mods-enabled/
sudo ln -s /etc/apache2/mods-available/proxy_http.load /etc/apache2/mods-enabled/
sudo ln -s /etc/apache2/mods-available/reqtimeout.conf /etc/apache2/mods-enabled/
sudo ln -s /etc/apache2/mods-available/reqtimeout.load /etc/apache2/mods-enabled/
sudo ln -s /etc/apache2/mods-available/vhost_alias.load /etc/apache2/mods-enabled/
</pre>

<p>Create a virtual host definition file in /etc/apache2/sites-available (make sure it looks something like 001-example.conf) and add something like the following to it (adjust for your atlas hostname, nunaliit port, directory path, etc.):</p>

<pre>
&lt;VirtualHost *:80&gt;
        ServerAdmin admin@example.com
        ServerName example.com

        ErrorLog /home/nunaliit/example/apache_logs/error.log
        LogLevel warn
        CustomLog /home/nunaliit/example/apache_logs/access.log combined

        ProxyRequests Off

        &lt;Proxy *&gt;
                Order deny,allow
                Allow from all
        &lt;/Proxy&gt;

        ProxyPass / http://127.0.0.1:8080/
        ProxyPassReverse / http://127.0.0.1:8080/
&lt;/VirtualHost&gt;
</pre>

<p>Link to sites-enabled</p>
<pre>
ln -s /etc/apache2/sites-available/001-example.conf /etc/apache2/sites-enabled
</pre>

<p>Restart Apache2</p>
<pre>
sudo service apache2 restart
</pre>

<h3>Optional Note:</h3>
<p>In order to put a site behind Apache basic authentication, you will need to do a couple additional things.</p>
<p>Add mod_headers</p>
<pre>
sudo ln -s /etc/apache2/mods-available/headers.load /etc/apache2/mods-enabled/
</pre>
<p>Add directives to your apache config file similar to the following. See the apache httpd docs for more info.</p>
<pre>
<Location />
   AuthName "Example Atlas"
   AuthType Basic
   AuthUserFile /home/nunaliit/atlas.example/htaccess
   Require valid-user
</Location>
RequestHeader unset Authorization
</pre>
