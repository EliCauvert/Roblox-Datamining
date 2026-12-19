local PlayButtonUpsellDialogDev = script:FindFirstAncestor("PlayButtonUpsellDialogDev")
local Parent = PlayButtonUpsellDialogDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local PlayButtonUpsellDialogViewModule = require(Parent.PlayButtonUpsellDialog.View.React.PlayButtonUpsellDialogView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "PlayButtonUpsellDialog",
	summary = "PlayButtonUpsellDialog in each state its Variants file names.",
	sample = require(PlayButtonUpsellDialogDev.PlayButtonUpsellDialogSample),
	variants = require(PlayButtonUpsellDialogDev.Stories.PlayButtonUpsellDialogVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), PlayButtonUpsellDialogViewModule (copy)
		return TypedReactModule.createElement(PlayButtonUpsellDialogViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}