local SponsoredTileDev = script:FindFirstAncestor("SponsoredTileDev")
local Parent = SponsoredTileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SponsoredTwoByOneTileModule = require(Parent.SponsoredTile.Components.SponsoredTwoByOneTile)
local SponsoredTwoByOneTileSampleModule = require(SponsoredTileDev.SponsoredTwoByOneTileSample)
local SponsoredTwoByOneTileVariantsModule = require(SponsoredTileDev.Stories.SponsoredTwoByOneTileVariants)
local ReactResult = SponsoredTwoByOneTileModule.react()
local SponsoredTwoByOneTile = ComponentStoryModule({
	name = "SponsoredTwoByOneTile",
	summary = "SponsoredTwoByOneTile in each state its Variants file names.",
	sample = SponsoredTwoByOneTileSampleModule,
	variants = SponsoredTwoByOneTileVariantsModule
})

return {
	name = SponsoredTwoByOneTile.name,
	summary = SponsoredTwoByOneTile.summary,
	roact = TypedReactModule,
	controls = SponsoredTwoByOneTile.controls,
	story = function(p1)
		-- upvalues: SponsoredTwoByOneTile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SponsoredTwoByOneTile.apply(if p1 then p1.controls else nil).viewModel,
			hiddenStateComponent = TypedReactModule.createElement("Frame"),
			overflowMenuComponent = TypedReactModule.createElement("Frame")
		})
	end
}