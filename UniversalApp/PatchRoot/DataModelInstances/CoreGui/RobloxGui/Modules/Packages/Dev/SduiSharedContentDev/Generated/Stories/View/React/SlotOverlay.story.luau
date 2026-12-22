local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SlotOverlayModule = require(Parent.SduiSharedContent.Components.SlotOverlay)
local SlotOverlaySampleModule = require(SduiSharedContentDev.SlotOverlaySample)
local SlotOverlayVariantsModule = require(SduiSharedContentDev.Stories.SlotOverlayVariants)
local ReactResult = SlotOverlayModule.react()
local SlotOverlay = ComponentStoryModule({
	name = "SlotOverlay",
	summary = "SlotOverlay in each state its Variants file names.",
	sample = SlotOverlaySampleModule,
	variants = SlotOverlayVariantsModule
})

return {
	name = SlotOverlay.name,
	summary = SlotOverlay.summary,
	roact = TypedReactModule,
	controls = SlotOverlay.controls,
	story = function(p1)
		-- upvalues: SlotOverlay (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, SlotOverlay.apply(if p1 then p1.controls else nil).viewModel)
	end
}