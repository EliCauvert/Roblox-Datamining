-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local ReactModule = require(Parent.React)
local ImpressionsModule = require(Parent.Impressions)
local ScreenSizeImpressionsTracker = ImpressionsModule.ScreenSizeImpressionsTracker
local UseImpressionsTaggerFunction = ImpressionsModule.useImpressionsTagger
local _ = require(Parent.AppCommonLib)
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local _ = require(Parent.PlayabilityRodux)
local SendPlayButtonContextualMessageImpressionEventFunction = DiscoveryAnalyticsModule.Events.sendPlayButtonContextualMessageImpressionEvent

return function(p1)
	-- upvalues: UseImpressionsTaggerFunction (copy), ReactModule (copy), SendPlayButtonContextualMessageImpressionEventFunction (copy), ScreenSizeImpressionsTracker (copy)
	local PlayabilityStatus = p1.playabilityStatus and p1.playabilityStatus.playabilityStatus
	local ContextualName: string = `PLAY_BUTTON_CONTEXTUAL_MESSAGE_{p1.universeId}_{PlayabilityStatus}`
	UseImpressionsTaggerFunction(p1.containerRef, ContextualName, 1)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: SendPlayButtonContextualMessageImpressionEventFunction (upval), p1 (copy), PlayabilityStatus (copy)
		if #p2 ~= 0 then
			SendPlayButtonContextualMessageImpressionEventFunction({
				universeId = p1.universeId,
				playabilityStatus = PlayabilityStatus,
				contextualMessage = p1.contextualMessage
			}, p1.pageContext)
		end
	end, {
		p1.universeId,
		p1.pageContext,
		PlayabilityStatus,
		p1.contextualMessage
	})
	
	if p1.contextualMessage and p1.contextualMessage ~= "" then
		return ReactModule.createElement(ScreenSizeImpressionsTracker, {
			ignoreBottomInset = true,
			pageContext = p1.pageContext,
			impressionsTag = ContextualName,
			scrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal,
			sendImpressions = UseResult
		})
	else
		return nil
	end
end