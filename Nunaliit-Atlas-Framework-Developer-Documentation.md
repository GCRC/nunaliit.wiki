<h2>SDK Structure</h2>

<p>The Nunaliit SDK is a command-line program written in Java. This program
creates and manages a set of files in a directory, known as the <b>atlas directory</b>. The 
configuration found in the atlas directory is used to connect to a CouchDB database, where
the atlas data is stored.</p>

<h3>Web Application</h3>

<h3>Servlet</h3>

<p>One command that the Nunaliit SDK provides is the "run" command. While running, the Nunaliit
framework employs Jetty to serve, over HTTP, the content of the atlas to a browser. Internally,
Nunaliit provides a Servlet, known as the <b>robot</b>, which  </p>