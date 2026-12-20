local SduiVideoPlaybackDev = script:FindFirstAncestor("SduiVideoPlaybackDev")
local Parent = SduiVideoPlaybackDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local VideoPlayerModule = require(Parent.SduiVideoPlayback.Components.VideoPlayer)
local VideoPlayerSampleModule = require(SduiVideoPlaybackDev.VideoPlayerSample)
local VideoPlayerVariantsModule = require(SduiVideoPlaybackDev.Stories.VideoPlayerVariants)
local ReactResult = VideoPlayerModule.react()
local VideoPlayer = ComponentStoryModule({
	name = "VideoPlayer",
	summary = "VideoPlayer in each state its Variants file names.",
	sample = VideoPlayerSampleModule,
	variants = VideoPlayerVariantsModule
})

return {
	name = VideoPlayer.name,
	summary = VideoPlayer.summary,
	roact = TypedReactModule,
	controls = VideoPlayer.controls,
	story = function(p1)
		-- upvalues: VideoPlayer (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = VideoPlayer.apply(if p1 then p1.controls else nil).viewModel,
			thumbnailComponent = TypedReactModule.createElement("Frame")
		})
	end
}