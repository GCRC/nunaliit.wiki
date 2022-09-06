## OpenLayers Canvas Documentation
The OpenLayers (`map`) canvas is based on the new OpenLayers library. This provides a lot of functionality not available in the old OpenLayers 2 map configuration. This new canvas is still in active development but is in use in production atlases.

### Required configuration
* `"canvasType": "map"`: Selects this canvas
* `"canvasName": "<name>"`: Name of this canvas for widgets and anything else to register against
* `"coordinates": {
    "initialBounds":
      "<minX>",
      "<minY>",
      "<maxX>",
      "<maxY>"
    ],
    "autoInitialBounds": <boolean>
  }`: Initial coordinates to fit into the map view when the module loads. If no bounds are provided the map will load, but will not be in a useful location. `autoInitialBounds` can be set to `true` or `false` but currently isn't working, see issue https://github.com/GCRC/nunaliit/issues/1082


### Optional configuration
Configuration that can be provided but has defaults.
