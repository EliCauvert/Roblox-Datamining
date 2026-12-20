local GamePlayButtonDev = script:FindFirstAncestor("GamePlayButtonDev")
local Parent = GamePlayButtonDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local PlayButtonModule = require(Parent.GamePlayButton.Components.PlayButton)
local PlayButtonSampleModule = require(GamePlayButtonDev.PlayButtonSample)
local PlayButtonVariantsModule = require(GamePlayButtonDev.Stories.PlayButtonVariants)
local ReactResult = PlayButtonModule.react()
local PlayButton = ComponentStoryModule({
	name = "PlayButton",
	summary = "PlayButton in each state its Variants file names.",
	sample = PlayButtonSampleModule,
	variants = PlayButtonVariantsModule
})

return {
	name = PlayButton.name,
	summary = PlayButton.summary,
	roact = TypedReactModule,
	controls = PlayButton.controls,
	story = function(p1)
		-- upvalues: PlayButton (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = PlayButton.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}