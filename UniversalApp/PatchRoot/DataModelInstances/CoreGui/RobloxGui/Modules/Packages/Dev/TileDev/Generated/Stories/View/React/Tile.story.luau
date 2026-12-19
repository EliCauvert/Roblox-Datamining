local TileDev = script:FindFirstAncestor("TileDev")
local Parent = TileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local TileModule = require(Parent.Tile.Components.Tile)
local TileSampleModule = require(TileDev.TileSample)
local TileVariantsModule = require(TileDev.Stories.TileVariants)
local ReactResult = TileModule.react()
local Tile = ComponentStoryModule({
	name = "Tile",
	summary = "Tile in each state its Variants file names.",
	sample = TileSampleModule,
	variants = TileVariantsModule
})

return {
	name = Tile.name,
	summary = Tile.summary,
	roact = TypedReactModule,
	controls = Tile.controls,
	story = function(p1)
		-- upvalues: Tile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, Tile.apply(if p1 then p1.controls else nil).viewModel)
	end
}