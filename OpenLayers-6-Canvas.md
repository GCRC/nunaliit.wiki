# OpenLayers Canvas Documentation
The OpenLayers (`map`) canvas is based on the new OpenLayers library. This provides a lot of functionality not available in the old OpenLayers 2 map configuration. This new canvas is still in active development but is in use in production atlases.

## Required configuration
### canvasType
`"canvasType": "map"`  
Selects this canvas

### canvasName
`"canvasName": "<name>"`  
Name of this canvas for widgets and anything else to register against

### coordinates 
```
"coordinates": {
    "initialBounds":
      "<minX>",
      "<minY>",
      "<maxX>",
      "<maxY>"
    ],
    "autoInitialBounds": <boolean>
  }
```
Initial coordinates to fit into the map view when the module loads. If no bounds are provided the map will load, but will not be in a useful location. `autoInitialBounds` can be set to `true` or `false` but currently isn't working, see issue https://github.com/GCRC/nunaliit/issues/1082

### backgrounds
`"backgrounds": [<array of background configs>]`  
Every map should have at least on background layer. Each background config has fields name, type and options.  
```
    "backgrounds": [
    {
      "name": "<name>",
      "type": "<type>",
      "options": {<options>}
    }
    ]
```
* name: Label for this background layer
* type: One of `"bing"`, `"wms"`, `"wmts"`, `"osm"`,`"stamen"`.
#### bing
Provide options with keys:
* `"key": "<api key>": Bing API key from Bing service
* `"imagerySet": <imagerySet>`: Imagery set to use, see Bing documentation (https://docs.microsoft.com/en-us/bingmaps/rest-services/imagery/get-imagery-metadata)

#### osm
Provide options with keys:
* `"url": <url template>`: URL template to use. See https://wiki.openstreetmap.org/wiki/Slippy_map_tilenames for details on URL structure. An example URL that will work is `"https://{a-c}.tile.openstreetmap.org/{z}/{x}/{y}.png"`

#### stamen
Provide options with keys:
* `"url": <url tempalte>`: URL template to use. See http://maps.stamen.com/#toner/ for details on URL structure. An example URL that will work is `"https://stamen-tiles-{s}.a.ssl.fastly.net/toner/{z}/{x}/{y}{r}.png"`
* `"layerName": "<layerName>"`: One of `"toner"`, `"terrain"`, `"watercolor"`. See http://maps.stamen.com/ for details

#### wms
Provide options with keys:
* `"url": "<url>"`: WMS url
* `"layers": "<layer>"`: WMS layer
* `"srs": "<srs>"`: Source reference system projection (e.x. "EPSG:3338")
* `"styles": "<styles>"`: (optional) WMS styles
* `"wmsLegend": "<boolean>"`: (optional) defaults to false. If true a legend will be fetched and displayed in the legend widget.
* `"WIDTH": "<width>"`: (optional) WMS width parameter.
* `"HEIGHT": "<height>"`: (optional) WMS height parameter.
* `"VERSION": "<version>"`: (optional) WMS version parameter.
* `"BBOX": "<bbox>"`: (optional) WMS bbox parameter.
* `"CRS": "<crs>"`: (optional) WMS CRS (coordinate reference system) parameter.
* `"bgcolor": "<bgcolor>": (optional) Background color parameter.

#### wmst
Provide options with keys:
* `"url": "<url>"`: The URL of the WMTS server
* `"layer": "<layer>"`: A string containing the layer name, to be assembled by the WMTS server.
* `"style": "<style>"`: A string containing the style name, to apply style to each named layer.
* `"requestEncoding": "<requestEncoding>"`: Sets the encoding (REST|KVP) of the tile requests.
* `"numZoomLevels": "<numZoomLevels>"`: Sets the number of zoom levels associated with the service.
* `"matrixSet": "<matrixSet>"`: Sets the matrixSet/projection name associated with the layer.
* `"srsName": "<srsName>"`: (optional) Sets the projection associated with the layer.
* `"layername": "<layername>"`: (optional) Sets the layername associated with the layer.
* `"opacity": "<opacity>"`: (optional) Sets the opacity associated with the layer.
* `"isBaseLayer": "<boolean>"`: (optional) `true` or `false`.

### Overlays
Overlays to show on the map. Each entry in the overlay array has configuration for that overlay.
```
    "overlays": [
    {
      "name": "2070's - RCP8.5 (in.)",
      "type": "wms",
      "visibility": false,
      "swipe": "right",
      "options": {}    
     ]
```
name : String that specifies the name of the layer
type : String that specifies the type of overlay. Possible values are: "couchdb", "model" and "wms".
options : Object defining parameters. Based on the type of overlay.
clustering : (optional) `true` or `false
swipe: (optional) `left` or `right`. Defaults to showing on both sides. Requires that `layerSwipe` is `true`.
visibility: (optional) if `true` the layer is visible by default, if `false` it is hidden by default.

#### couchdb

#### model

#### wms

### styles
See the conditional map styling documentation  at https://github.com/GCRC/nunaliit/wiki/Nunaliit-Documentation-for-Atlas-Builders#conditional-map-styling


### Optional configuration
Configuration that can be provided but has defaults.
* `"layerSwipe": <boolean>`: Defaults to false. When set to true the map will have a slider in the middle that can be moved left and right to show layers based on their config. Overlay layers will be displayed on the right, left or both depending on the `swipe` config. Valid options are:
  * `"swipe": "right"`: Overlay displayed on the right side of the slider.
  * `"swipe": "left"`: Overlay displayed on the left side of the slider.
  * `swipe` config set to any other value or left out: Overlay displayed on both sides of the slider.
* `"wmsGetFeatureInfo": <boolean>`: `true` or `false`, defaults to false. If true then clicking on the WMS overlays will request feature info from the WMS service and display the value in a popup dialog.
* 