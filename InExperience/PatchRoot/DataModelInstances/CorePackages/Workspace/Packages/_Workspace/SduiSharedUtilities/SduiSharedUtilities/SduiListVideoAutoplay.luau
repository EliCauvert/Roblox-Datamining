-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local PageContext = require(Parent.AppPageShell).PageContext
local ScrollDetector = require(Parent.ScrollTelemetry).ScrollDetector
local ViewportVideoAutoplaySync = require(Parent.VideoUtils).ViewportVideoAutoplaySync
local UseFeedVideoScrollCallbacksModule = require(SduiSharedUtilities.hooks.useFeedVideoScrollCallbacks)

return function(p1)
	-- upvalues: ReactModule (copy), PageContext (copy), UseFeedVideoScrollCallbacksModule (copy), ViewportVideoAutoplaySync (copy), ScrollDetector (copy)
	local VerticalScrollingFrameRef = ReactModule.useContext(PageContext).verticalScrollingFrameRef
	local ViewportVideoAutoplayController = p1.viewportVideoAutoplayController
	local UseFeedVideoScrollCallbacksModuleResult, UseFeedVideoScrollCallbacksModuleResult2 = UseFeedVideoScrollCallbacksModule(ViewportVideoAutoplayController)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		ViewportVideoAutoplaySync = ReactModule.createElement(ViewportVideoAutoplaySync, {
			viewportAutoplayController = ViewportVideoAutoplayController,
			scrollingFrameRef = VerticalScrollingFrameRef
		}),
		ScrollDetector = ReactModule.createElement(ScrollDetector, {
			scrollingFrameRef = VerticalScrollingFrameRef,
			onScrollStart = UseFeedVideoScrollCallbacksModuleResult,
			onScrollSettled = UseFeedVideoScrollCallbacksModuleResult2
		})
	})
end