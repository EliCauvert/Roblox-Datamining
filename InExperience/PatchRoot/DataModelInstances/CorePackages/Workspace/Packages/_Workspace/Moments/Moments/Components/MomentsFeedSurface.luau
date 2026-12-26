-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local FeedModule = require(Moments.Components.Feed)
local ConstantsModule = require(Moments.Constants)
local MomentsHostContextModule = require(Moments.MomentsHostContext)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagProfileRenderAvatarMoments = require(Parent.SharedFlags).FFlagProfileRenderAvatarMoments
local Feed = FeedModule.Feed

return function(p1)
	-- upvalues: FFlagProfileRenderAvatarMoments (copy), MomentsHostContextModule (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), ReactModule (copy), Feed (copy), View (copy), ConstantsModule (copy), FoundationProvider (copy), ColorMode (copy)
	local BottomInset = p1.bottomInset or 0
	local UseMomentsHostResult = if FFlagProfileRenderAvatarMoments then MomentsHostContextModule.useMomentsHost() else nil
	local NoUseMomentsHostResult: boolean = UseMomentsHostResult == nil or UseMomentsHostResult.isTopShell ~= false
	local Properties = if FFlagMomentsRenderAvatarPostsInFeed then { Transparency = 1 } else nil
	local Element = ReactModule.createElement(Feed, {
		source = p1.source,
		active = (not FFlagProfileRenderAvatarMoments or NoUseMomentsHostResult) and p1.active,
		playbackActive = (not FFlagProfileRenderAvatarMoments or NoUseMomentsHostResult) and p1.playbackActive,
		telemetry = p1.telemetry,
		inactiveDestination = p1.inactiveDestination,
		controllerRef = p1.controllerRef,
		initialIndex = p1.initialIndex,
		trackSurfaceLoad = p1.trackSurfaceLoad,
		emptyState = p1.emptyState,
		caughtUpState = p1.caughtUpState,
		appNavBarHideAfterSwipes = p1.appNavBarHideAfterSwipes
	})
	local RenderFeedContainerFunction = p1.renderFeedContainer
	local Element1 = if RenderFeedContainerFunction == nil then ReactModule.createElement(View, {
		tag = "size-full",
		backgroundStyle = Properties,
		padding = if BottomInset > 0 then { bottom = UDim.new(0, BottomInset) } else nil,
		ZIndex = ConstantsModule.DisplayOrder.Feed
	}, { Feed = Element }) else RenderFeedContainerFunction(Element)
	
	return ReactModule.createElement(View, {
		backgroundStyle = Properties,
		tag = {
			["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
			["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed
		}
	}, {
		FoundationContainer = ReactModule.createElement(View, { tag = "size-full", backgroundStyle = Properties }, {
			OnVideoUI = ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, { FeedContainer = Element1, Header = p1.header })
		})
	})
end