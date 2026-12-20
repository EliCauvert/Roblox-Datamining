local PortPlaceholderDev = script:FindFirstAncestor("PortPlaceholderDev")
local Parent = PortPlaceholderDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local PortPlaceholderViewModule = require(Parent.PortPlaceholder.View.React.PortPlaceholderView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "PortPlaceholder",
	summary = "PortPlaceholder in each state its Variants file names.",
	sample = require(PortPlaceholderDev.PortPlaceholderSample),
	variants = require(PortPlaceholderDev.Stories.PortPlaceholderVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), PortPlaceholderViewModule (copy)
		return TypedReactModule.createElement(PortPlaceholderViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}