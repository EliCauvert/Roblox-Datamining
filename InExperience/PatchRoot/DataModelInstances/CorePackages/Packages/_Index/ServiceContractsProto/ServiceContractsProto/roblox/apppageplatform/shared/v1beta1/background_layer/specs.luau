return {
	messages = {
		ImageBackground = "ImageBackground|1,resource_identifier,,s,,",
		BackgroundLayer = "BackgroundLayer|1,image_background,,m,ImageBackground,oneof:kind",
		ArrayOfBackgroundLayerProp = "ArrayOfBackgroundLayerProp|1,literal,,m,ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer,oneof:kind;2,binding_path,,s,,oneof:kind;3,conditional,,m,ArrayOfBackgroundLayerProp_ConditionalOptions,oneof:kind",
		ArrayOfBackgroundLayerProp_ConditionalOption = "ConditionalOption|1,condition,,m,prop_condition.PropCondition,;2,literal,,m,ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer,oneof:kind;3,binding_path,,s,,oneof:kind",
		ArrayOfBackgroundLayerProp_ConditionalOptions = "ConditionalOptions|1,options,,m,ArrayOfBackgroundLayerProp_ConditionalOption,repeated",
		ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer = "ArrayOfBackgroundLayer|1,array,,m,BackgroundLayer,repeated"
	},
	enums = {},
	exports = {
		"ImageBackground", "BackgroundLayer", "ArrayOfBackgroundLayerProp",
		"ArrayOfBackgroundLayerProp_ConditionalOption",
		"ArrayOfBackgroundLayerProp_ConditionalOptions",
		"ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer"
	}
}