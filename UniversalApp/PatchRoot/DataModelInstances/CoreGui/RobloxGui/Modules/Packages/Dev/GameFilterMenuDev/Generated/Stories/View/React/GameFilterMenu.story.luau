local GameFilterMenuDev = script:FindFirstAncestor("GameFilterMenuDev")
local Parent = GameFilterMenuDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GameFilterMenuViewModule = require(Parent.GameFilterMenu.View.React.GameFilterMenuView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "GameFilterMenu",
	summary = "GameFilterMenu in each state its Variants file names.",
	sample = require(GameFilterMenuDev.GameFilterMenuSample),
	variants = require(GameFilterMenuDev.Stories.GameFilterMenuVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), GameFilterMenuViewModule (copy)
		return TypedReactModule.createElement(GameFilterMenuViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}