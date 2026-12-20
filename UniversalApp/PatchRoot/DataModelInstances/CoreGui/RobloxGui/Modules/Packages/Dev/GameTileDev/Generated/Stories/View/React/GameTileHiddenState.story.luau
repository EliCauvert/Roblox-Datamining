local GameTileDev = script:FindFirstAncestor("GameTileDev")
local Parent = GameTileDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local GameTileHiddenStateModule = require(Parent.GameTile.Components.GameTileHiddenState)
local GameTileHiddenStateSampleModule = require(GameTileDev.GameTileHiddenStateSample)
local GameTileHiddenStateVariantsModule = require(GameTileDev.Stories.GameTileHiddenStateVariants)
local ReactResult = GameTileHiddenStateModule.react()
local GameTileHiddenState = ComponentStoryModule({
	name = "GameTileHiddenState",
	summary = "GameTileHiddenState in each state its Variants file names.",
	sample = GameTileHiddenStateSampleModule,
	variants = GameTileHiddenStateVariantsModule
})

return {
	name = GameTileHiddenState.name,
	summary = GameTileHiddenState.summary,
	roact = TypedReactModule,
	controls = GameTileHiddenState.controls,
	story = function(p1)
		-- upvalues: GameTileHiddenState (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, GameTileHiddenState.apply(if p1 then p1.controls else nil).viewModel)
	end
}