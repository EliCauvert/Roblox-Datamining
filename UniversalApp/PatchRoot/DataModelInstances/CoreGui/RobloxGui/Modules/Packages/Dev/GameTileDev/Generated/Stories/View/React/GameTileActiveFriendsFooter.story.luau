local GameTileDev = script:FindFirstAncestor("GameTileDev")
local Parent = GameTileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local GameTileActiveFriendsFooterModule = require(Parent.GameTile.Components.GameTileActiveFriendsFooter)
local GameTileActiveFriendsFooterSampleModule = require(GameTileDev.GameTileActiveFriendsFooterSample)
local GameTileActiveFriendsFooterVariantsModule = require(GameTileDev.Stories.GameTileActiveFriendsFooterVariants)
local ReactResult = GameTileActiveFriendsFooterModule.react()
local GameTileActiveFriendsFooter = ComponentStoryModule({
	name = "GameTileActiveFriendsFooter",
	summary = "GameTileActiveFriendsFooter in each state its Variants file names.",
	sample = GameTileActiveFriendsFooterSampleModule,
	variants = GameTileActiveFriendsFooterVariantsModule
})

return {
	name = GameTileActiveFriendsFooter.name,
	summary = GameTileActiveFriendsFooter.summary,
	roact = TypedReactModule,
	controls = GameTileActiveFriendsFooter.controls,
	story = function(p1)
		-- upvalues: GameTileActiveFriendsFooter (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = GameTileActiveFriendsFooter.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}