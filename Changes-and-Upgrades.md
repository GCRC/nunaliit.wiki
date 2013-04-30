#From version 2.03 to version 2.1

## Handlebar

The technology used to render content based on a schema was changed from mustache.js to handlebar.js. Both libraries used a similar mark up language. However, there are slight variations between the two that can cause issues to atlas already deployed. Mainly, in Handlebar, there is no inheritance of properties in a given context. Therefore, given a JSON object:

`{
   "a": {
      "number": 1
   }
}
`

the following is valid Handlebar:

`
{{#a}}
   {{#number}}
      <div>
         A Number: {{.}}
      </div>
   {{/number}}
{{/a}}
`

However, templates previously based on Mustache.js may no longer work. For example, the following template, which used to work with Mustache.js, is no longer valid when using Handlebar.js:
`
{{#a}}
   {{#number}}
      <div>
         A Number: {{number}}
      </div>
   {{/number}}
{{/a}}
`

