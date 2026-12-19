local GameSortMenuDev = script:FindFirstAncestor("GameSortMenuDev")
local Parent = GameSortMenuDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GameSortMenuViewModule = require(Parent.GameSortMenu.View.React.GameSortMenuView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "GameSortMenu",
	summary = "GameSortMenu in each state its Variants file names.",
	sample = require(GameSortMenuDev.GameSortMenuSample),
	variants = require(GameSortMenuDev.Stories.GameSortMenuVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), GameSortMenuViewModule (copy)
		return TypedReactModule.createElement(GameSortMenuViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}