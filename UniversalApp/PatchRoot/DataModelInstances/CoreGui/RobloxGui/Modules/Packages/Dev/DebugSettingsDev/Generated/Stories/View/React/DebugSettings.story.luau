local DebugSettingsDev = script:FindFirstAncestor("DebugSettingsDev")
local Parent = DebugSettingsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local DebugSettingsViewModule = require(Parent.DebugSettings.View.React.DebugSettingsView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "DebugSettings",
	summary = "DebugSettings in each state its Variants file names.",
	sample = require(DebugSettingsDev.DebugSettingsSample),
	variants = require(DebugSettingsDev.Stories.DebugSettingsVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), DebugSettingsViewModule (copy)
		return TypedReactModule.createElement(DebugSettingsViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}