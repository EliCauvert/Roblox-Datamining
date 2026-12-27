local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FeedMuteToggleContainerModule = require(Moments.Components.FeedMuteToggle.FeedMuteToggleContainer)
local View = FoundationModule.View

return function()
	-- upvalues: ReactModule (copy), View (copy), FeedMuteToggleContainerModule (copy)
	return ReactModule.createElement(View, {
		tag = "position-top-center anchor-bottom-center auto-xy padding-bottom-large"
	}, {
		Toggle = ReactModule.createElement(FeedMuteToggleContainerModule, { placement = "PlayButton" })
	})
end