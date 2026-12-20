local FoundationChromeDev = script:FindFirstAncestor("FoundationChromeDev")
local Parent = FoundationChromeDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local StudioCtaModule = require(Parent.FoundationChrome.Components.StudioCta)
local StudioCtaSampleModule = require(FoundationChromeDev.StudioCtaSample)
local StudioCtaVariantsModule = require(FoundationChromeDev.Stories.StudioCtaVariants)
local ReactResult = StudioCtaModule.react()
local StudioCta = ComponentStoryModule({
	name = "StudioCta",
	summary = "StudioCta in each state its Variants file names.",
	sample = StudioCtaSampleModule,
	variants = StudioCtaVariantsModule
})

return {
	name = StudioCta.name,
	summary = StudioCta.summary,
	roact = TypedReactModule,
	controls = StudioCta.controls,
	story = function(p1)
		-- upvalues: StudioCta (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = StudioCta.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}