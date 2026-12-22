local SduiDialogRouteDev = script:FindFirstAncestor("SduiDialogRouteDev")
local Parent = SduiDialogRouteDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiDialogRouteViewModule = require(Parent.SduiDialogRoute.View.React.SduiDialogRouteView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "SduiDialogRoute",
	summary = "SduiDialogRoute in each state its Variants file names.",
	sample = require(SduiDialogRouteDev.SduiDialogRouteSample),
	variants = require(SduiDialogRouteDev.Stories.SduiDialogRouteVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), SduiDialogRouteViewModule (copy)
		return TypedReactModule.createElement(SduiDialogRouteViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}