<h2>Obtaining and Installing Nunaliit</h2>
<ol>
<li><a href="#obtaining">Obtaining Nunaliit</a></li>
<li><a href="#installing">Installing Nunaliit</a>
<ul>
<li><a href="#prerequisites">Prerequisites</a></li>
<li><a href="#jdk_ubuntu">Installing Java JDK on Ubuntu 12.04</a></li>
<li><a href="#install_couchdb">Installing CouchDb on Ubuntu 12.04</a></li>
<li><a href="#imagemagick_ubuntu">Installing ImageMagick on Ubuntu 12.04</a></li>
<li><a href="#ffmpeg_ubuntu">Installing FFMpeg on Ubuntu 12.04</a></li>
<li><a href="#avcodec_ubuntu">Installing libavcodec-extra-53 on Ubuntu 12.04</a></li>
<li><a href="#magic_ubuntu">Fixing Magic File on Ubuntu 12.04</a></li>
</ul>
</li>
</ol>
<!-- ****************************************************************************** -->
<h2><a name="obtaining">Obtaining Nunaliit</a></h2>

<p>Nunaliit is packaged as a zip or tar.gz file. The latest version can be downloaded from <a href="http://nunaliit.org">nunaliit.org</a></p>

<!-- ****************************************************************************** -->
<h2><a name="installing">Installing Nunaliit</a></h2>

<p>On a Linux installation, one must obtain the TAR file containing Nunaliit.
Simply uncompress the installation file in a directory accessible to all that are to
use it.</p>
<pre>
cd /usr/local
tar -zxvf nunaliit2-couch-sdk-X.Y-nunaliit.tar.gz
chmod -R o+r,o+x nunaliit2-couch-sdk-X.Y-nunaliit
export PATH=$PATH:/usr/local/nunaliit2-couch-sdk-X.Y-nunaliit/bin
</pre>

<h3><a name="prerequisites">Prerequisites</a></h3>

<p>Nunaliit depends on the following other projects:
<ul>
	<li><b>Java JDK</b> : The tools in Nunaliit are
	built using Java. Therefore, a JDK must be install on the platform where
	the framework is to be used. Java JDK version 6 or better is recommended.</li>
	
	<li><b>CouchDb</b> : This version of Nunaliit stores
	it information in CouchDb, a schema-less database. A version of CouchDb
	with a revision of 1.2 or better is recommended.</li>
	
	<li><b>ImageMagick</b> : The command-line tools from ImageMagick are called
	to transform images uploaded to the atlas. ImageMagick with a version of 6.6
	or better is recommended.</li>
	
	<li><b>FFMpeg</b> : The command-line tools from the FFMpeg suite are used
	to transform video and audio files uploaded to the atlas. FFMpeg with a
	version of 0.8 or better is recommended. Also, the CODECs necessary to FFMpeg
	to handle X.264 are required </li>
</ul>
</p>

<p>Ubuntu 12.04 is recommended to run Nunaliit, since this is the
platform where it is tested the most. Other platforms can be used to run the framework
as long as the prerequisites are met.</p>

<p>Besides installed prerequisites, Ubuntu 12.04 requires some configuration fixes
so that the framework will function properly:
<ul>
	<li><b>File Magic Fix</b> : The file command tool is used to determine the type of
	files uploaded to the atlas. However, some files are not recognized appropriately
	without applying a fix to the magic file.</li>
</ul>
</p> 

<h3><a name="jdk_ubuntu">Installing Java JDK on Ubuntu 12.04</a></h3>

<pre>
sudo apt-get install openjdk-6-jdk
</pre>

<h3><a name="install_couchdb">Installing CouchDb on Ubuntu 12.04</a></h3>

<p>
If you already have couchdb installed, you may choose to skip this section. Note that CouchDB 1.2 
is currently what we use and test on. The Ubuntu 12.04 repository only contains version 1.0.1. 
The following instructions are for building and installing Apache CouchDB (1.2.1 as of this writing) and it's dependencies. <strong>This will take a while. Work through it one line at a time.</strong>
</p>
<pre>
### make sure you have a couchdb user for the daemon, and couchb group also
## get developer tools dependencies
sudo apt-get install -y g++
sudo apt-get install -y erlang-dev erlang-manpages erlang-base-hipe erlang-eunit erlang-nox erlang-xmerl erlang-inets
### other packages that are not required but may be useful
# - require GUI packages / X
# sudo apt-get install -y erlang-observer erlang-appmon erlang-debugger erlang-et
# - useful erlang tools to develop with
# sudo apt-get install -y erlang-dialyzer erlang-percept erlang-typer erlang-edoc erlang-os-mon erlang-runtime-tools erlang-inviso erlang-tools

### couchdb developer dependencies
sudo apt-get install -y libmozjs185-dev libicu-dev libcurl4-gnutls-dev libtool
### unpack source
cd /tmp && wget http://archive.apache.org/dist/couchdb/1.2.1/apache-couchdb-1.2.1.tar.gz
tar xvzf apache-couchdb-1.2.1.tar.gz
cd apache-couchdb-*
./configure && make
### install
sudo make install

### remove leftovers from ubuntu packages (may not be necessary)
sudo rm /etc/logrotate.d/couchdb /etc/init.d/couchdb

### install logrotate and initd scripts
sudo ln -s /usr/local/etc/logrotate.d/couchdb /etc/logrotate.d/couchdb
sudo ln -s /usr/local/etc/init.d/couchdb  /etc/init.d
sudo update-rc.d couchdb defaults

# vi /etc/passwd here and change home directory to /usr/local/var/lib/couchdb/, couchdb user is created during make && make install

# change file ownership from root to couchdb user and adjust permissions
chown -R couchdb: /usr/local/var/{lib,log,run}/couchdb /usr/local/etc/couchdb
chmod 0770 /usr/local/var/{lib,log,run}/couchdb/
chmod 664 /usr/local/etc/couchdb/*.ini
chmod 775 /usr/local/etc/couchdb/*.d
</pre>
<p>
You must then enable the couchdb admin account and set the admin password at the end of `/usr/local/etc/couchdb/local.ini`
<br/>
Then set `bind_address = 0.0.0.0` in `/usr/local/etc/couchdb/local.ini`
<br/>
Finally, start couchdb with
</p>
<pre>
sudo /etc/init.d/couchdb start
</pre>

<h3><a name="imagemagick_ubuntu">Installing ImageMagick on Ubuntu 12.04</a></h3>

<pre>
sudo apt-get install imagemagick
</pre>

<h3><a name="ffmpeg_ubuntu">Installing FFMpeg on Ubuntu 12.04</a></h3>

<pre>
sudo apt-get update
sudo apt-get install ffmpeg
</pre>

<h3><a name="avcodec_ubuntu">Installing libavcodec-extra-53 on Ubuntu 12.04</a></h3>

<pre>
sudo wget http://www.medibuntu.org/sources.list.d/precise.list
sudo wget http://www.medibuntu.org/sources.list.d/precise.list --output-document=/etc/apt/sources.list.d/medibuntu.list
sudo apt-get update
sudo apt-get install medibuntu-keyring
sudo apt-get update
sudo apt-get install libavcodec-extra-53
</pre>

<h3><a name="magic_ubuntu">Fixing Magic File on Ubuntu 12.04</a></h3>

<p>Edit the file /etc/magic and add the following lines to it:</p>

<pre>
4       string          ftyp            ISO Media
>8      string          MSNV            \b, MPEG v4 system, version 2
!:mime  video/mp4
</pre>

<p>Once installed, return to the [[Nunaliit Atlas Framework Atlas Builder Documentation|Nunaliit Atlas Framework Atlas Builder Documentation]] to get started.</p>