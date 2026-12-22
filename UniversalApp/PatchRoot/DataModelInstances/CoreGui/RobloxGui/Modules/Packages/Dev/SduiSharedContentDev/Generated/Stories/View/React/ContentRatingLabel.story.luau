local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local ContentRatingLabelModule = require(Parent.SduiSharedContent.Components.ContentRatingLabel)
local ContentRatingLabelSampleModule = require(SduiSharedContentDev.ContentRatingLabelSample)
local ContentRatingLabelVariantsModule = require(SduiSharedContentDev.Stories.ContentRatingLabelVariants)
local ReactResult = ContentRatingLabelModule.react()
local ContentRatingLabel = ComponentStoryModule({
	name = "ContentRatingLabel",
	summary = "ContentRatingLabel in each state its Variants file names.",
	sample = ContentRatingLabelSampleModule,
	variants = ContentRatingLabelVariantsModule
})

return {
	name = ContentRatingLabel.name,
	summary = ContentRatingLabel.summary,
	roact = TypedReactModule,
	controls = ContentRatingLabel.controls,
	story = function(p1)
		-- upvalues: ContentRatingLabel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, ContentRatingLabel.apply(if p1 then p1.controls else nil).viewModel)
	end
}