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

<p>The web application is composed of:
<ul>
	<li>HTML Pages</li>
	<li>CSS Files</li>
	<li>Javascript</li>
	<li>JSON data obtained using AJAX</li>
	<li>Background imagery, usually obtained from the Internet</li>
</ul>
</p>

<h3>Servlet</h3>

<p>One command that the Nunaliit SDK provides is the "run" command. While running, the Nunaliit
framework employs Jetty to serve, over HTTP, the content of the atlas to the client's browser. Internally,
Nunaliit provides a Servlet, known as the <b>robot</b>, which  </p>