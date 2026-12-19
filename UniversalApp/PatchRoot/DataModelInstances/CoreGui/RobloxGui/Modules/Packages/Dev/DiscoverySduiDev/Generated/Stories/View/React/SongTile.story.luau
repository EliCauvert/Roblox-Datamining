local DiscoverySduiDev = script:FindFirstAncestor("DiscoverySduiDev")
local Parent = DiscoverySduiDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SongTileModule = require(Parent.DiscoverySdui.Components.SongTile)
local SongTileSampleModule = require(DiscoverySduiDev.SongTileSample)
local SongTileVariantsModule = require(DiscoverySduiDev.Stories.SongTileVariants)
local ReactResult = SongTileModule.react()
local SongTile = ComponentStoryModule({
	name = "SongTile",
	summary = "SongTile in each state its Variants file names.",
	sample = SongTileSampleModule,
	variants = SongTileVariantsModule
})

return {
	name = SongTile.name,
	summary = SongTile.summary,
	roact = TypedReactModule,
	controls = SongTile.controls,
	story = function(p1)
		-- upvalues: SongTile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SongTile.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}