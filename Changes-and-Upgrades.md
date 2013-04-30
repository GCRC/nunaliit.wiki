<h2>From version 2.03 to version 2.1</h2>

<h3>Handlebar</h3>

The technology used to render content based on a schema was changed from mustache.js to handlebar.js. Both libraries used a similar mark up language. However, there are slight variations between the two that can cause issues to atlas already deployed. Mainly, in Handlebar, there is no inheritance of properties in a given context. Therefore, given a JSON object:

<pre>
{
   "a": {
      "number": 1
   }
}
</pre>

the following is valid Handlebar:

<pre>
{{#a}}
   {{#number}}
      &lt;div&gt;
         A Number: {{.}}
      &lt;/div&gt;
   {{/number}}
{{/a}}
</pre>

However, templates previously based on Mustache.js may no longer work. For example, the following template, which used to work with Mustache.js, is no longer valid when using Handlebar.js:

<pre>
{{#a}}
   {{#number}}
      &lt;div&gt;
         A Number: {{number}}
      &lt;/div&gt;
   {{/number}}
{{/a}}
</pre>
