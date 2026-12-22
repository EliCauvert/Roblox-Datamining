local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local PlaceholderTileModule = require(Parent.SduiSharedContent.Components.PlaceholderTile)
local PlaceholderTileSampleModule = require(SduiSharedContentDev.PlaceholderTileSample)
local PlaceholderTileVariantsModule = require(SduiSharedContentDev.Stories.PlaceholderTileVariants)
local ReactResult = PlaceholderTileModule.react()
local PlaceholderTile = ComponentStoryModule({
	name = "PlaceholderTile",
	summary = "PlaceholderTile in each state its Variants file names.",
	sample = PlaceholderTileSampleModule,
	variants = PlaceholderTileVariantsModule
})

return {
	name = PlaceholderTile.name,
	summary = PlaceholderTile.summary,
	roact = TypedReactModule,
	controls = PlaceholderTile.controls,
	story = function(p1)
		-- upvalues: PlaceholderTile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, PlaceholderTile.apply(if p1 then p1.controls else nil).viewModel)
	end
}