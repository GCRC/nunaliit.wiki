<h2>Obtaining and Installing Nunaliit</h2>
<ol>
<li><a href="#prerequisites">Installing Prerequisites</a></li>
<li><a href="#obtaining">Obtaining Nunaliit</a></li>
<li><a href="#installing">Installing Nunaliit</a></li>
</ol>

<!-- ****************************************************************************** -->
<h2><a name="prerequisites">Installing Prerequisites</a></h2>

<p>Nunaliit depends on several other open-source pieces of software.</p>

<p>Ubuntu 18.04 Server is recommended to run Nunaliit. If that is what you are using, then follow this document for detailed instructions: [[Prerequisite install on Ubuntu 18.04 LTS]].</p>
<p>It may be possible to run Nunaliit on other platforms if the prerequisites are met and we'd appreciate your documentation of the process if you are successful. In broad strokes, you will need:
<ul>
<li><b>Java</b> : Nunaliit server side code is written in Java. A Java Runtime Environment
must be installed on the system where the framework is to be used. Java JRE version 6 or better is recommended. Note that to compile Nunaliit from source, a Java Development Kit (JDK) is required.</li>

<li><b>CouchDb</b> : This version of Nunaliit stores
it information in CouchDb, a schema-less database. A version of CouchDb
with a revision of 2.x is recommended. The new version 3 of CouchDB has not been tested with Nunaliit yet but is expected to cause problems so please avoid it for now.</li>

<li><b>ImageMagick</b> : The command-line tools from ImageMagick are called
to transform images uploaded to the atlas. ImageMagick with a version of 6.6
or better is recommended.</li>
	
<li><b>FFMpeg</b> : The command-line tools from the FFMpeg suite are used
to transform video and audio files uploaded to the atlas. FFMpeg with a
version of 0.8 or better is recommended. Also, the CODECs necessary to FFMpeg
to handle X.264 are required.</li>
</ul>
</p>

<p>Besides installed prerequisites, some platforms may require small configuration changes so that the framework will function properly:
<ul>
	<li><b>File Magic Fix</b> : The file command tool is used to determine the type of
	files uploaded to the atlas. However, some files are not recognized appropriately
	without applying a fix to the magic file.</li>
</ul>
</p>
<p>
If you run into issues, have a look at the Ubuntu-specific instructions above as they may help clarify things.
</p>

<!-- ****************************************************************************** -->
<h2><a name="obtaining">Obtaining Nunaliit</a></h2>
<p>Once you have the prerequisites installed, it is time to get Nunaliit installed.</p>
<p>Nunaliit is packaged as a zip or tar.gz file. The latest version can be downloaded from <a href="http://nunaliit.org">nunaliit.org</a></p>

<!-- ****************************************************************************** -->
<h2><a name="installing">Installing Nunaliit</a></h2>

<p>On a UNIX-like installation such as Ubuntu, uncompress the installation file in a suitable location for applications and add its bin folder to your path. e.g:</p>
<pre>
cd /usr/local
tar -zxvf nunaliit_VERSION_DATE_BUILD.tar.gz
chmod -R o+r,o+x nunaliit_VERSION_DATE_BUILD
export PATH=$PATH:/usr/local/nunaliit_VERSION_DATE_BUILD/bin
</pre>

<!-- ****************************************************************************** -->
<p>Once installed, return to the [[Nunaliit Documentation for Atlas Builders]] to get started.</p>