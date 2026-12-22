local TetheredPopoverDev = script:FindFirstAncestor("TetheredPopoverDev")
local Parent = TetheredPopoverDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local TetheredPopoverModule = require(Parent.TetheredPopover.Components.TetheredPopover)
local TetheredPopoverSampleModule = require(TetheredPopoverDev.TetheredPopoverSample)
local TetheredPopoverVariantsModule = require(TetheredPopoverDev.Stories.TetheredPopoverVariants)
local ReactResult = TetheredPopoverModule.react()
local TetheredPopover = ComponentStoryModule({
	name = "TetheredPopover",
	summary = "TetheredPopover in each state its Variants file names.",
	sample = TetheredPopoverSampleModule,
	variants = TetheredPopoverVariantsModule
})

return {
	name = TetheredPopover.name,
	summary = TetheredPopover.summary,
	roact = TypedReactModule,
	controls = TetheredPopover.controls,
	story = function(p1)
		-- upvalues: TetheredPopover (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = TetheredPopover.apply(if p1 then p1.controls else nil).viewModel,
			renderAnchor = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame")
			end,
			renderContent = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame")
			end,
			children = TypedReactModule.createElement("Frame")
		})
	end
}