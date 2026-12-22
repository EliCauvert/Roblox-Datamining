local DiscoverySduiDev = script:FindFirstAncestor("DiscoverySduiDev")
local Parent = DiscoverySduiDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local GameSortDropDownModule = require(Parent.DiscoverySdui.Components.GameSortDropDown)
local GameSortDropDownSampleModule = require(DiscoverySduiDev.GameSortDropDownSample)
local GameSortDropDownVariantsModule = require(DiscoverySduiDev.Stories.GameSortDropDownVariants)
local ReactResult = GameSortDropDownModule.react()
local GameSortDropDown = ComponentStoryModule({
	name = "GameSortDropDown",
	summary = "GameSortDropDown in each state its Variants file names.",
	sample = GameSortDropDownSampleModule,
	variants = GameSortDropDownVariantsModule
})

return {
	name = GameSortDropDown.name,
	summary = GameSortDropDown.summary,
	roact = TypedReactModule,
	controls = GameSortDropDown.controls,
	story = function(p1)
		-- upvalues: GameSortDropDown (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = GameSortDropDown.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}