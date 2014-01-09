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

<h3><a name="jdk_ubuntu">Installing Headless Java JRE on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install -y openjdk-7-jre-headless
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
(Or on Ubuntu 13.10, sudo service couchdb restart)
</p>

<h3><a name="imagemagick_ubuntu">Installing ImageMagick on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install -y imagemagick
</pre>

<h3><a name="ffmpeg_ubuntu">Installing FFMpeg on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install -y ffmpeg
</pre>

<h3><a name="avcodec_ubuntu">Installing libavcodec-extra-53 on Ubuntu 13.04</a></h3>

<pre>
sudo apt-get install -y ubuntu-restricted-extras
sudo apt-get install -y libavformat-extra-53 libavcodec-extra-53
</pre>
<p>
Note that for some packages you may need to enable additional Ubuntu repositories in your Apt sources file (/etc/apt/sources.list - e.g. "Multiverse" repository for ubuntu-restricted-extras).  Refer to the documentation for Ubuntu or other sources for more information on this process.
</p>  

<h3><a name="magic_ubuntu">Fixing Magic File on Ubuntu 13.04</a></h3>

<p>Edit the file /etc/magic and add the following lines to it:</p>

<pre>
4       string          ftyp            ISO Media
>8      string          MSNV            \b, MPEG v4 system, version 2
!:mime  video/mp4

#MP3 with ID3 tag
0       string      ID3     audio/mpeg
!:mime  audio/mpeg
</pre>