local TileDev = script:FindFirstAncestor("TileDev")
local Parent = TileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local TileFooterModule = require(Parent.Tile.Components.TileFooter)
local TileFooterSampleModule = require(TileDev.TileFooterSample)
local TileFooterVariantsModule = require(TileDev.Stories.TileFooterVariants)
local ReactResult = TileFooterModule.react()
local TileFooter = ComponentStoryModule({
	name = "TileFooter",
	summary = "TileFooter in each state its Variants file names.",
	sample = TileFooterSampleModule,
	variants = TileFooterVariantsModule
})

return {
	name = TileFooter.name,
	summary = TileFooter.summary,
	roact = TypedReactModule,
	controls = TileFooter.controls,
	story = function(p1)
		-- upvalues: TileFooter (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, TileFooter.apply(if p1 then p1.controls else nil).viewModel)
	end
}