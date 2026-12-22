local Components = script:FindFirstAncestor("Components")
local VideoPlayer = Components.VideoPlayer

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "VideoPlayer" }, {
	viewModel = require(VideoPlayer.VideoPlayerViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: VideoPlayer (copy)
			return require(VideoPlayer.View.React.VideoPlayerView)
		end
	}
})