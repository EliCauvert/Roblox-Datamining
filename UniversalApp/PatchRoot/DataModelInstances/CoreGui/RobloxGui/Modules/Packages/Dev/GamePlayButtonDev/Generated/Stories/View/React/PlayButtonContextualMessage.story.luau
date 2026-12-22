local GamePlayButtonDev = script:FindFirstAncestor("GamePlayButtonDev")
local Parent = GamePlayButtonDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local PlayButtonContextualMessageModule = require(Parent.GamePlayButton.Components.PlayButtonContextualMessage)
local PlayButtonContextualMessageSampleModule = require(GamePlayButtonDev.PlayButtonContextualMessageSample)
local PlayButtonContextualMessageVariantsModule = require(GamePlayButtonDev.Stories.PlayButtonContextualMessageVariants)
local ReactResult = PlayButtonContextualMessageModule.react()
local PlayButtonContextualMessage = ComponentStoryModule({
	name = "PlayButtonContextualMessage",
	summary = "PlayButtonContextualMessage in each state its Variants file names.",
	sample = PlayButtonContextualMessageSampleModule,
	variants = PlayButtonContextualMessageVariantsModule
})

return {
	name = PlayButtonContextualMessage.name,
	summary = PlayButtonContextualMessage.summary,
	roact = TypedReactModule,
	controls = PlayButtonContextualMessage.controls,
	story = function(p1)
		-- upvalues: PlayButtonContextualMessage (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = PlayButtonContextualMessage.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}