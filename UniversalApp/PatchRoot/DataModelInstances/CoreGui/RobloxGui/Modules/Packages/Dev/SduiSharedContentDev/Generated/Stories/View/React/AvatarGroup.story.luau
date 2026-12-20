local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local AvatarGroupModule = require(Parent.SduiSharedContent.Components.AvatarGroup)
local AvatarGroupSampleModule = require(SduiSharedContentDev.AvatarGroupSample)
local AvatarGroupVariantsModule = require(SduiSharedContentDev.Stories.AvatarGroupVariants)
local ReactResult = AvatarGroupModule.react()
local AvatarGroup = ComponentStoryModule({
	name = "AvatarGroup",
	summary = "AvatarGroup in each state its Variants file names.",
	sample = AvatarGroupSampleModule,
	variants = AvatarGroupVariantsModule
})

return {
	name = AvatarGroup.name,
	summary = AvatarGroup.summary,
	roact = TypedReactModule,
	controls = AvatarGroup.controls,
	story = function(p1)
		-- upvalues: AvatarGroup (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, AvatarGroup.apply(if p1 then p1.controls else nil).viewModel)
	end
}