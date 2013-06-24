<h2>Table of Contents</h2>
<p>
<ol>
<li><a href="#sdk">SDK Structure</a></li>
<ul>
<li><a href="#sdk_webapp">Web Application</a></li>
</ul>
<li><a href="#building">Building Nunaliit</a></li>
<li><a href="#project">Nunaliit Project</a></li>
<li><a href="#project_modules">Sub-Modules</a></li>
</ol>
</p>

<h2><a name="sdk">SDK Structure</a></h2>

<p>The Nunaliit SDK is a command-line program written in Java. This program
creates and manages a set of files in a directory, known as the <b>atlas directory</b>. The 
configuration found in the atlas directory is used to connect to a CouchDB database, where
the atlas data is stored.</p>

<p>Nunaliit, the project that hosts the Nunaliit SDK, uses Maven 2 to build the components of
the platform, which includes the SDK.</p>

<h3><a name="sdk_webapp">Web Application</a></h3>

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

<!-- ****************************************************************************** -->
<h2><a name="project">Nunaliit Project</a></h2>

<p>
	The Nunaliit Project is a Java project managed by Maven composed of multiple sub-modules. The
	sub-module that generates the Nunaliit SDK is nunaliit2-couch-sdk. The relations of this sub-module
	to other sub-modules in the Nunaliit project can be inferred by following the dependencies declared
	in Maven. Please, refer to the sub-module pom.xml file.  
</p>

<h2><a name="project_modules">Sub-Modules</a></h2>
<p>
	A quick description of all sub-modules:
	<ul>
		<li><b>nunaliit2-adhocQueries</b>: 
			<i>Not used in Nunaliit Couch SDK.</i>
			This is a servlet that implements custom queries to a SQL database. Queries
			can be defined in configuration files and requested from the wen application. 
		</li>
		<li><b>nunaliit2-atlas-couch</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			This sub-module assembles a WAR file that can be used to deploy an atlas
			based on CouchDb.
		</li>
		<li><b>nunaliit2-atlas-relations</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			This sub-module assembles a WAR file that can be used to deploy an atlas
			based on JDBC.
		</li>
		<li><b>nunaliit2-auth-common</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Jar library that provides classes and functions common to all authentication
			servlets.
		</li>
		<li><b>nunaliit2-auth-cookie</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			This sub-module provides a web filter used to manage user authentication
			by using HTTP cookies to track users.
		</li>
		<li><b>nunaliit2-auth-http</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			This sub-module provides a web filter used to manage user authentication
			by using HTTP authentication to track users.
		</li>
		<li><b>nunaliit2-contributions</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Servlet used to accept user contributions in atlas implementations based on JDBC.
		</li>
		<li><b>nunaliit2-couch-application</b>:
			Web application project that contains resources for building the
			_design/atlas CouchDb Design Document. This sub-module contains all the code associated
			with views and document validation. It also includes the code for all tool pages.
		</li>
		<li><b>nunaliit2-couch-client</b>:
			Java library that implements a generic client to CouchDb. It also provides classes
			to dump and restore documents to a CouchDb database.
		</li>
		<li><b>nunaliit2-couch-command</b>:
			Implements the "nunaliit" command-line utility used in the Nunaliit SDK. This is the
			main entry point for the Nunaliit SDK. 
		</li>
		<li><b>nunaliit2-couch-config</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Servlet used to configure other servlets when the project is used to create a WAR deployed
			on a servlet container.
		</li>
		<li><b>nunaliit2-couch-export</b>:
			Servlet that provides exporting of data from a CouchDb database.
		</li>
		<li><b>nunaliit2-couch-mobile</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Includes code for iPad application. Also, includes code required to build a design
			document used by mobile applications.
		</li>
		<li><b>nunaliit2-couch-onUpload</b>:
			Implements plug-in for Upload Servlet. This is the code that is called every time a file
			is uploaded. This sub-module also includes the code related to the on-going thread that
			implements "robot" behaviour, where the database is constantly monitored and work is
			performed for file approval. Finally, this sub-module also contains the code that initiates
			multimedia, GPX and PDF conversions. 
		</li>
		<li><b>nunaliit2-couch-replication</b>:
			This sub-module implements an on-going task that can trigger replication based on
			information found in configuration.
		</li>
		<li><b>nunaliit2-couch-sdk</b>:
			This sub-module assembles the "nunaliit" command-line utility with resource files required
			at run-time. This is the sub-module that generates the "Nunaliit Couch SDK".
		</li>
		<li><b>nunaliit2-couch-server</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			This is a WAR sub-module used to assemble the necessary parts to create a Web application,
			deployable on a Servlet Container, for an atlas based on CouchDb.
		</li>
		<li><b>nunaliit2-couch-user</b>:
			Implements a servlet used to access user information from _users database, in CouchDb.
			This sub-module also contains the code required to build the design document _design/nunaliit
			which is installed in the _users database.
		</li>
		<li><b>nunaliit2-couch-utils</b>:
			Java library used to perform Nunaliit-specific action on CouchDb database JSON documents.
		</li>
		<li><b>nunaliit2-css</b>:
			Java library used to handle CSS files. Generates a command-line utility used by other
			sub-modules to merge CSS files.
		</li>
		<li><b>nunaliit2-dbSec</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Java library that implements authorization services for accessing data from a database
			accessed over JDBC. The configuration for authorization is stored in the database.
		</li>
		<li><b>nunaliit2-dbWeb</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Servlet that implements a web interface to the dbSec services.
		</li>
		<li><b>nunaliit2-geom</b>:
			Java library that provides basic interface and functions to handle geometries. Includes
			support for handling GeoJSON and Well-Known Text (WKT).
		</li>
		<li><b>nunaliit2-gpx</b>:
			Java library used to read GPX files.
		</li>
		<li><b>nunaliit2-gpx-jaxb</b>:
			JAXB project used to generate all the classes for handling GPX, based on the GPX schema
			documents. 
		</li>
		<li><b>nunaliit2-javascript</b>:
			Java library used to handle Javascript files. Generates a command-line utility used by other
			sub-modules to merge and minimize Javascript files.
		</li>
		<li><b>nunaliit2-jdbc</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Code used to connect to a JDBC database based on information found in configuration files.
		</li>
		<li><b>nunaliit2-jdbc-json</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Servlet used to query JDBC database using JSON interface.
		</li>
		<li><b>nunaliit2-js</b>:
			This sub-module includes all the Javascript files necessary for creating
			the Nunaliit Javascript libraries. It also includes the supporting CSS files. 
		</li>
		<li><b>nunaliit2-js-external</b>:
			This sub-module includes third party Javascript libraries required for
			the proper functioning of Nunaliit.
		</li>
		<li><b>nunaliit2-json</b>:
			Java library that provides supporting functions in handling JSON.
		</li>
		<li><b>nunaliit2-multimedia</b>:
			Java library that provides interface to command-line utilities that handle
			multimedia files, such as avconv (formerly ffmpeg), ImageMagick and file (linux).
		</li>
		<li><b>nunaliit2-onUpload</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Plug-in for upload service dedicated to handling uploaded files in a atlas
			configured for JDBC database.
		</li>
		<li><b>nunaliit2-progress</b>:
			Servlet that provides progress information to the web client. Mostly used during
			file upload.
		</li>
		<li><b>nunaliit2-search</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			Servlet used to accept text search requests for atlas based on JDBC database.
		</li>
		<li><b>nunaliit2-upload</b>:
			Servlet that provide the capability of uploading files. It accepts an upload listening
			plug-in which is triggered when a new file is uploaded.
		</li>
		<li><b>nunaliit2-utils</b>:
			Java library that provides general common functions.
		</li>
		<li><b>nunaliit2-war-relations</b>:
			<i>Not used in Nunaliit Couch SDK.</i>
			This is a WAR sub-module used to assemble the necessary parts to create a Web application,
			deployable on a Servlet Container, for an atlas based on JDBC.
		</li>
	</ul>
</p>