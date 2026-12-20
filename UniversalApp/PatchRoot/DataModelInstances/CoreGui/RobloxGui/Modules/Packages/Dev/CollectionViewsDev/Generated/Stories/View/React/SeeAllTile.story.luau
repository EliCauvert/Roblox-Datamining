local CollectionViewsDev = script:FindFirstAncestor("CollectionViewsDev")
local Parent = CollectionViewsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SeeAllTileModule = require(Parent.CollectionViews.Components.SeeAllTile)
local SeeAllTileSampleModule = require(CollectionViewsDev.SeeAllTileSample)
local SeeAllTileVariantsModule = require(CollectionViewsDev.Stories.SeeAllTileVariants)
local ReactResult = SeeAllTileModule.react()
local SeeAllTile = ComponentStoryModule({
	name = "SeeAllTile",
	summary = "SeeAllTile in each state its Variants file names.",
	sample = SeeAllTileSampleModule,
	variants = SeeAllTileVariantsModule
})

return {
	name = SeeAllTile.name,
	summary = SeeAllTile.summary,
	roact = TypedReactModule,
	controls = SeeAllTile.controls,
	story = function(p1)
		-- upvalues: SeeAllTile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, SeeAllTile.apply(if p1 then p1.controls else nil).viewModel)
	end
}