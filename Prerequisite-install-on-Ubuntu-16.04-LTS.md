<p><strong>Please note</strong>: Things can change and these instructions may no longer be applicable. If something isn't working, please consult the official documentation for the respective component to find the latest/greatest way of installing.</p>
<p>
Before starting, make sure your repositories and system are up to date:
<pre>
sudo apt-get update
sudo apt-get dist-upgrade
</pre>
And consider rebooting if core libraries or kernel updates were part of the updates:
<pre>
sudo reboot
</pre>
</p>

<h3><a name="jdk_ubuntu">Installing Headless Java JRE on Ubuntu 16.04</a></h3>

<pre>
sudo apt-get install -y openjdk-8-jre-headless
</pre>

<h3><a name="install_couchdb">Installing Couch DB on Ubuntu 16.04</a></h3>

<pre>
sudo apt-get install -y couchdb
</pre>

<p>
You must then set `bind_address = 0.0.0.0` in `/etc/couchdb/local.ini`
<br/>
and restart couchdb:
<pre>
sudo systemctl restart couchdb
</pre>
<br/>
Lastly, you must then enable the couchdb admin account by accessing the couchdb web interface (called Futon) by pointing your web browser at your server URL (e.g. http://example.com:5984/_utils/ ) and click the link in the bottom right to create the admin user and set its password. Make a note of these details as you will need them when creating a Nunaliit atlas later.
<br/>
</p>

<h3><a name="imagemagick_ubuntu">Installing ImageMagick on Ubuntu 16.04</a></h3>

<pre>
sudo apt-get install -y imagemagick
</pre>

<h3><a name="avcodec_ubuntu">Installing ffmpeg and extras on Ubuntu 16.04</a></h3>

<pre>
sudo apt-get install -y ffmpeg libav-tools ubuntu-restricted-extras libavcodec-extra
</pre>

<h3><a name="magic_ubuntu">Fixing Magic File on Ubuntu 16.04</a></h3>

<p>Edit the file /etc/magic and append the following lines to it:</p>

<pre>
4       string          ftyp            ISO Media
>8      string          MSNV            \b, MPEG v4 system, version 2
!:mime  video/mp4

#MP3 with ID3 tag
0       string      ID3     audio/mpeg
!:mime  audio/mpeg
</pre>


<h3><a name="optional_apache">Optionally configuring Apache2 as a reverse proxy virtual host (after installing Nunaliit and creating an atlas)</a></h3>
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

<p>Create logs directory specified above</p>
<pre>
sudo mkdir /home/nunaliit/example/apache_logs
</pre>

<p>Restart Apache2</p>
<pre>
sudo systemctl restart apache2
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

