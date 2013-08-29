<p><strong>Please note</strong>: Things can change and these instructions may no longer be applicable. If something isn't working, please consult the official documentation for the respective component to find the latest/greatest way of installing.</p>

<p>Besides installed prerequisites, Ubuntu 13.04 requires some configuration fixes
so that the framework will function properly:
<ul>
	<li><b>File Magic Fix</b> : The file command tool is used to determine the type of
	files uploaded to the atlas. However, some files are not recognized appropriately
	without applying a fix to the magic file.</li>
</ul>
</p> 

<h3><a name="jdk_ubuntu">Installing Headless Java JRE on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install openjdk-7-jre-headless
</pre>

<h3><a name="install_couchdb">Installing Couch DB on Ubuntu 13.04</a></h3>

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
sudo /etc/init.d/couchdb restart
</pre>
</p>

<h3><a name="imagemagick_ubuntu">Installing ImageMagick on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install imagemagick
</pre>

<h3><a name="ffmpeg_ubuntu">Installing FFMpeg on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get update
sudo apt-get install ffmpeg
</pre>

<h3><a name="avcodec_ubuntu">Installing libavcodec-extra-53 on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install -y libavformat-extra-53 libavcodec-extra-53
</pre>

<h3><a name="magic_ubuntu">Fixing Magic File on Ubuntu 13.04</a></h3>

<p>Edit the file /etc/magic and add the following lines to it:</p>

<pre>
4       string          ftyp            ISO Media
>8      string          MSNV            \b, MPEG v4 system, version 2
!:mime  video/mp4
</pre>