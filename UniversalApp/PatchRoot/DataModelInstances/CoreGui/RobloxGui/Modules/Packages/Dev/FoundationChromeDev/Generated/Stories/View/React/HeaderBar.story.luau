local FoundationChromeDev = script:FindFirstAncestor("FoundationChromeDev")
local Parent = FoundationChromeDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local HeaderBarModule = require(Parent.FoundationChrome.Components.HeaderBar)
local HeaderBarSlotsModule = require(FoundationChromeDev.HeaderBarSlots)
local HeaderBarSampleModule = require(FoundationChromeDev.HeaderBarSample)
local HeaderBarVariantsModule = require(FoundationChromeDev.Stories.HeaderBarVariants)
local ReactResult = HeaderBarModule.react()
local HeaderBar = ComponentStoryModule({
	name = "HeaderBar",
	summary = "HeaderBar in each state its Variants file names.",
	sample = HeaderBarSampleModule,
	variants = HeaderBarVariantsModule,
	slots = HeaderBarSlotsModule
})

return {
	name = HeaderBar.name,
	summary = HeaderBar.summary,
	roact = TypedReactModule,
	controls = HeaderBar.controls,
	story = function(p1)
		-- upvalues: TypedReactModule (copy), HeaderBar (copy), ReactResult (copy)
		TypedReactModule.useEffect(function()
			-- upvalues: HeaderBar (upval)
			return function()
				-- upvalues: HeaderBar (upval)
				HeaderBar.dispose()
			end
		end, {})
		local ApplyResult = HeaderBar.apply(if p1 then p1.controls else nil)
		
		return TypedReactModule.createElement(ReactResult, {
			viewModel = ApplyResult.viewModel,
			shell = ApplyResult.slots.shell
		})
	end
}