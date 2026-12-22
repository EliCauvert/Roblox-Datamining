local SduiCollectionItemFrameDev = script:FindFirstAncestor("SduiCollectionItemFrameDev")
local Parent = SduiCollectionItemFrameDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SduiCollectionItemFrameModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame)
local SduiCollectionItemFrameSampleModule = require(SduiCollectionItemFrameDev.SduiCollectionItemFrameSample)
local SduiCollectionItemFrameVariantsModule = require(SduiCollectionItemFrameDev.Stories.SduiCollectionItemFrameVariants)
local ReactResult = SduiCollectionItemFrameModule.react()
local SduiCollectionItemFrame = ComponentStoryModule({
	name = "SduiCollectionItemFrame",
	summary = "SduiCollectionItemFrame in each state its Variants file names.",
	sample = SduiCollectionItemFrameSampleModule,
	variants = SduiCollectionItemFrameVariantsModule
})

return {
	name = SduiCollectionItemFrame.name,
	summary = SduiCollectionItemFrame.summary,
	roact = TypedReactModule,
	controls = SduiCollectionItemFrame.controls,
	story = function(p1)
		-- upvalues: SduiCollectionItemFrame (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, SduiCollectionItemFrame.apply(if p1 then p1.controls else nil).viewModel)
	end
}