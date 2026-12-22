local TileDev = script:FindFirstAncestor("TileDev")
local Parent = TileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local BoundTileModule = require(Parent.Tile.Components.BoundTile)
local BoundTileSampleModule = require(TileDev.BoundTileSample)
local BoundTileVariantsModule = require(TileDev.Stories.BoundTileVariants)
local ReactResult = BoundTileModule.react()
local BoundTile = ComponentStoryModule({
	name = "BoundTile",
	summary = "BoundTile in each state its Variants file names.",
	sample = BoundTileSampleModule,
	variants = BoundTileVariantsModule
})

return {
	name = BoundTile.name,
	summary = BoundTile.summary,
	roact = TypedReactModule,
	controls = BoundTile.controls,
	story = function(p1)
		-- upvalues: BoundTile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = BoundTile.apply(if p1 then p1.controls else nil).viewModel,
			backgroundImageComponent = TypedReactModule.createElement("Frame"),
			bottomButtonComponent = TypedReactModule.createElement("Frame"),
			ctaButtonComponent = TypedReactModule.createElement("Frame"),
			footerComponent = TypedReactModule.createElement("Frame"),
			imageComponent = TypedReactModule.createElement("Frame"),
			focusNavigationActionsComponent = TypedReactModule.createElement("Frame"),
			thumbnailOverlayComponent = TypedReactModule.createElement("Frame"),
			thumbnailOverflowMenuComponent = TypedReactModule.createElement("Frame"),
			titleComponent = TypedReactModule.createElement("Frame"),
			renderHoverState = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame")
			end
		})
	end
}