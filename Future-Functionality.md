This page describes some potential upcoming features in Nunaliit.  Please keep in mind that these features are under active development and iteration, and may evolve before they are integrated into a release.

# Atlas Document
* Introduces a new document to Nunaliit atlases.  This document has a fixed identifier of `atlas`.
* Resides under `/docs/atlas/`, and should be named `nunaliit_atlas.json`. The contents of the `/docs/atlas` folder are:
```
atlas
├── _id.txt
├── nunaliit_atlas.json
└── nunaliit_schema.txt
```
* The atlas document contains a title, navigation, and metadata.  For example:
```
{
  "nunaliit_type": "atlas",
  "title": "Atlas Title",
  "nunaliit_navigation": {
    "nunaliit_type": "navigation",
    "title": {
      "nunaliit_type": "localized",
      "en": "Atlas",
      "fr": "L'Atlas"
    },
    "items": [
      {
        "title": {
          "nunaliit_type": "localized",
          "en": "Default Module",
          "fr": "Module de Base"
        },
        "module": "module.demo",
        "items": [
          {
            "module": "module.demo"
          }
        ]
      },
      {
        "title": {
          "nunaliit_type": "localized",
          "en": "Tools",
          "fr": "Outils"
        },
        "href": "./tools/index.html"
      }
    ]
  },
  "nunaliit_metadata": {
    "license": "https://www.apache.org/licenses/LICENSE-2.0.html",
    "creator": {
      "contactPoint": {
        "@type": "ContactPoint",
        "contactType": "Office",
        "telephone": "+1-111-111-1111",
        "email": "info@example.com"
      },
      "@type": "Organization",
      "name": "Example.com",
      "url": "https://example.com/"
    },
    "dateCreated": "2020-01-31",
    "keywords": [
    ],
    "temporalCoverage": "2018-01/..",
    "@type": "Dataset",
    "name": "An Atlas Example",
    "description": "A description of the atlas, should be minimum of 50 characters to meet the Schema.org specification.",
    "spatialCoverage": {
      "geo": {
        "@type": "GeoShape",
        "box": "-75.1,45.1 -75.2,45.2"
      },
      "@type": "Place"
    },
    "@context": {
      "@vocab": "http://schema.org"
    },
    "url": "https://example.com/atlas"
  }
}
```

The immediate intents of using this new atlas document are:
1. A single document for atlas-wide settings;
1. Document to store the atlas navigation configuration, under `nunaliit_navigation`;
1. Document to store atlas metadata (e.g., Schema.org), for dataset discovery and any other motivations to share atlas metadata. Metadata goes under `nunaliit_metadata`;

## Navigation


## Metadata

## sitemap.xml

Nunaliit now provides a servlet mapping to `<scheme>://<atlas-url>:<optional-port>/sitemap.xml`. The sitemap is built using the `nunaliit_navigation` items in the `atlas` document.  The contents of `sitemap.xml` cannot be overwritten by an atlas builder.

## robots.txt

Nunaliit now provides a servlet mapping to `<scheme>://<atlas-url>:<optional-port>/robots.txt`.  The default response is simply:

```
Sitemap: <scheme>://<atlas-url>:<optional-port>/sitemap.xml
```

An atlas builder can customize the robots.txt that is served to web crawlers.  Simply add a `robots.txt` file to the root of `htdocs`, add any custom configuration and run `nunaliit update`.  Remember that the servlet automatically adds a path to the sitemap, so this should not be included in the custom `robots.txt` file.

# Atlas and Module Metadata

