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

<p>Nunaliit depends on having the following additional software installed. See below for some detailed instructions on installing these on the systems we use.
<ul>
	<li><b>Java</b> : Nunaliit server side code is written in Java. A Java Runtime Environment
must be installed on the system where the framework is to be used. Java JRE version 6 or better is recommended. Note that to compile Nunaliit from source, a Java Development Kit (JDK) is required.</li>
	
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

<p>Besides installed prerequisites, some platforms may require small configuration changes so that the framework will function properly:
<ul>
	<li><b>File Magic Fix</b> : The file command tool is used to determine the type of
	files uploaded to the atlas. However, some files are not recognized appropriately
	without applying a fix to the magic file.</li>
</ul>
</p> 

<p>Ubuntu 13.04 Server is recommended to run Nunaliit, since the installation of a more recent version of CouchDB is present in the official repositories. It may be possible to run Nunaliit on other platforms if the prerequisites are met.</p>

<p>
Recommended: [[Prerequisite install for Ubuntu 13.04 Server]]<br/>
Old: [[Prerequisite install for Ubuntu 12.04 Server]]
</p>

<p>Once installed, return to the [[Atlas Builder Documentation]] to get started.</p>