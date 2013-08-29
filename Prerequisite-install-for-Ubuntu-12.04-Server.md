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