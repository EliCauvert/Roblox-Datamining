-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local ReactModule = require(Moments.Parent.React)
local FeedMuteToggleViewModule = require(script.Parent.FeedMuteToggleView)
local _ = require(script.Parent.getFeedMuteVariant)
local MomentContextModule = require(Moments.Components.Feed.Items.Moment.MomentContext)
local UseFeedMuteButtonImpressionModule = require(script.Parent.useFeedMuteButtonImpression)
local UseFeedMuteToggleViewModelModule = require(script.Parent.useFeedMuteToggleViewModel)

return function(Frame)
	-- upvalues: MomentContextModule (copy), UseFeedMuteToggleViewModelModule (copy), UseFeedMuteButtonImpressionModule (copy), ReactModule (copy), FeedMuteToggleViewModule (copy)
	local UseMomentResult = MomentContextModule.useMoment()
	local UseFeedMuteToggleViewModelModuleResult = UseFeedMuteToggleViewModelModule(Frame.placement, UseMomentResult.momentId)
	UseFeedMuteButtonImpressionModule(Frame.placement, UseMomentResult.momentId, if Frame.placement == "UnderMore" then "feedMuteToggle" else nil)
	
	return ReactModule.createElement(FeedMuteToggleViewModule, {
		isMuted = UseFeedMuteToggleViewModelModuleResult.isMuted,
		onActivated = UseFeedMuteToggleViewModelModuleResult.onActivated,
		placement = Frame.placement,
		LayoutOrder = Frame.LayoutOrder
	})
end