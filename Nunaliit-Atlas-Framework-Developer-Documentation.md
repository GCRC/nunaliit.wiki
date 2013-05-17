<h2>SDK Structure</h2>

<p>The Nunaliit SDK is a command-line program written in Java. This program
creates and manages a set of files in a directory, known as the <b>atlas directory</b>. The 
configuration found in the atlas directory is used to connect to a CouchDB database, where
the atlas data is stored.</p>

<p>Nunaliit, the project that hosts the Nunaliit SDK, uses Maven 2 to build the components of
the platform, which includes the SDK.</p>

<h3>Web Application</h3>

<p>The product of the Nunaliit framework is a web application accessible to anyone armed with a
web browser. Via this web application, a user can view or update information found in the atlas.</p>

<p>The web application is served, over HTTP, by the Nunaliit SDK when the command "run" is specified.
While running, the Nunaliit framework employs Jetty to serve the content of the atlas to the client's browser.</p>

<img src="n2_command_line.png"/>

<p>The web application is composed of:
<ul>
	<li>HTML Pages</li>
	<li>CSS Files</li>
	<li>Javascript</li>
	<li>Background imagery</li>
	<li>JSON data</li>
	<li>Web services</li>
</ul>
</p>

<p>All HTML pages, CSS files and Javascript files are stored in the CouchDb database. They are
served to the browser via the Nunaliit SDK. In particular, the Jetty servlet container is
configured to proxy those files given some URL patterns.</p>

<p>The maps served in Nunaliit require background imagery. This imagery is usually served
directly from the Internet (without interventions from Nunaliit) using services such
as Google Maps, Bing or OpenStreet.</p>

<p>The information displayed by the Nunaliit framework and used to control user interaction
is served as JSON data obtained by the browser using AJAX. The data is stored in the CouchDb
database and is proxied by the Jetty servlet container embedded within the Nunaliit
SDK.</p>

<p>To supplement the data found in the database, a number of web services are required. These
web services are implemented using servlets supplied by Nunaliit and include services such
as upload service, multi-media conversion service, export services, and others.</p>

<p>The web services in Nunaliit are often referred to as the "Nunaliit Robot", since these
services implement threads that are periodically active, independent of incoming requests. These
threads monitor the database and perform work such as uploading approved media files.</p>

<!-- ****************************************************************************** -->
<h2><a name="building">Building Nunaliit</a></h2>

<p>Nunaliit can be built from the Nunaliit source repository. The tools required
to build Nunaliit are:
<ul>
	<li>Git</li>
	<li>Java JDK</li>
	<li>maven2</li>
	<li>ant</li>
</ul>
</p>

<p>Here are the steps required to build Nunaliit from source.</p>

<h3>1. Check out the Nunaliit project</h3>
<pre>
git clone https://github.com/GCRC/nunaliit.git
</pre>

<h3>2. Build Nunaliit</h3>
<pre>
cd nunaliit
mvn install
</pre>

<h3>3. Locate packaged files</h3>
<p>Nunaliit is packaged in two versions during the build 
process: one TAR file (gzipped) and one ZIP file. For Linux/MacOS installation,
the TAR file is preferred.</p>

<p>Both files are located in the directory: .../nunaliit/nunaliit2-couch-sdk/target</p>
