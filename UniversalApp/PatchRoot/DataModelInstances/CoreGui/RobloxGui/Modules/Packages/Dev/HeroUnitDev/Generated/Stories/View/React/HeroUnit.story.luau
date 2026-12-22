local HeroUnitDev = script:FindFirstAncestor("HeroUnitDev")
local Parent = HeroUnitDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local HeroUnitModule = require(Parent.HeroUnit.Components.HeroUnit)
local HeroUnitSampleModule = require(HeroUnitDev.HeroUnitSample)
local HeroUnitVariantsModule = require(HeroUnitDev.Stories.HeroUnitVariants)
local ReactResult = HeroUnitModule.react()
local HeroUnit = ComponentStoryModule({
	name = "HeroUnit",
	summary = "HeroUnit in each state its Variants file names.",
	sample = HeroUnitSampleModule,
	variants = HeroUnitVariantsModule
})

return {
	name = HeroUnit.name,
	summary = HeroUnit.summary,
	roact = TypedReactModule,
	controls = HeroUnit.controls,
	story = function(p1)
		-- upvalues: HeroUnit (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, HeroUnit.apply(if p1 then p1.controls else nil).viewModel)
	end
}