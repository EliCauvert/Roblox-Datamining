local GameDetailsSquadDev = script:FindFirstAncestor("GameDetailsSquadDev")
local Parent = GameDetailsSquadDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GameDetailsSquadViewModule = require(Parent.GameDetailsSquad.View.React.GameDetailsSquadView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "GameDetailsSquad",
	summary = "GameDetailsSquad in each state its Variants file names.",
	sample = require(GameDetailsSquadDev.GameDetailsSquadSample),
	variants = require(GameDetailsSquadDev.Stories.GameDetailsSquadVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), GameDetailsSquadViewModule (copy)
		return TypedReactModule.createElement(GameDetailsSquadViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}