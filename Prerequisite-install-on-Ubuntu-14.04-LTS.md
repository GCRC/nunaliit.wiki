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

<h3><a name="jdk_ubuntu">Installing Headless Java JRE on Ubuntu 14.04</a></h3>

<pre>
sudo apt-get install -y openjdk-7-jre-headless
</pre>

<h3><a name="install_couchdb">Installing Couch DB on Ubuntu 14.04</a></h3>

<pre>
sudo apt-get install -y couchdb
</pre>

<p>
You must then enable the couchdb admin account and set the admin password at the end of `/etc/couchdb/local.ini`
<br/>
Then set `bind_address = 0.0.0.0` in `/etc/couchdb/local.ini`
<br/>
Lastly, restart couchdb:
<pre>
sudo service couchdb restart
</pre>
<br/>
Note: If the atlas will need to simplify large geometries and a timeout error is reported, the os_process_timeout value may need to be increased. E.g. 'os_process_timeout = 50000' in '/etc/couchdb/local.ini'
<br/>
</p>

<h3><a name="imagemagick_ubuntu">Installing ImageMagick on Ubuntu 14.04</a></h3>

<pre>
sudo apt-get install -y imagemagick
</pre>

<h3><a name="avcodec_ubuntu">Installing libav-tools on Ubuntu 14.04</a></h3>

<pre>
sudo apt-get install -y libav-tools ubuntu-restricted-extras
sudo apt-get install -y libavcodec-extra-54 libavformat-extra-54
</pre>

<h3><a name="magic_ubuntu">Fixing Magic File on Ubuntu 14.04</a></h3>

<p>Edit the file /etc/magic and append the following lines to it:</p>

<pre>
4       string          ftyp            ISO Media
>8      string          MSNV            \b, MPEG v4 system, version 2
!:mime  video/mp4

#MP3 with ID3 tag
0       string      ID3     audio/mpeg
!:mime  audio/mpeg
</pre>
