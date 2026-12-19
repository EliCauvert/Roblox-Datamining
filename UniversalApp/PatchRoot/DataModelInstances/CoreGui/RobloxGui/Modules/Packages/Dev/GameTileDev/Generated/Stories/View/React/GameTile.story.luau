local GameTileDev = script:FindFirstAncestor("GameTileDev")
local Parent = GameTileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local GameTileModule = require(Parent.GameTile.Components.GameTile)
local GameTileSampleModule = require(GameTileDev.GameTileSample)
local GameTileVariantsModule = require(GameTileDev.Stories.GameTileVariants)
local ReactResult = GameTileModule.react()
local GameTile = ComponentStoryModule({
	name = "GameTile",
	summary = "GameTile in each state its Variants file names.",
	sample = GameTileSampleModule,
	variants = GameTileVariantsModule
})

return {
	name = GameTile.name,
	summary = GameTile.summary,
	roact = TypedReactModule,
	controls = GameTile.controls,
	story = function(p1)
		-- upvalues: GameTile (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = GameTile.apply(if p1 then p1.controls else nil).viewModel,
			activeFriendsFooterComponent = TypedReactModule.createElement("Frame"),
			backgroundImageComponent = TypedReactModule.createElement("Frame"),
			bottomButtonComponent = TypedReactModule.createElement("Frame"),
			ctaButtonComponent = TypedReactModule.createElement("Frame"),
			focusNavigationActionsComponent = TypedReactModule.createElement("Frame"),
			footerComponent = TypedReactModule.createElement("Frame"),
			footerTrailingComponent = TypedReactModule.createElement("Frame"),
			hiddenStateComponent = TypedReactModule.createElement("Frame"),
			imageComponent = TypedReactModule.createElement("Frame"),
			overflowMenuComponent = TypedReactModule.createElement("Frame"),
			thumbnailOverlayComponent = TypedReactModule.createElement("Frame"),
			titleComponent = TypedReactModule.createElement("Frame"),
			videoPlayerComponent = TypedReactModule.createElement("Frame")
		})
	end
}