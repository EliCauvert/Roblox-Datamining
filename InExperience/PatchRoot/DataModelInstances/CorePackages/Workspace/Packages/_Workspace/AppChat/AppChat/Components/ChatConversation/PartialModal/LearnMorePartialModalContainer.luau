-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local UseAnalyticsModule = require(AppChat.Analytics.useAnalytics)
local UseCallbackFunction = ReactModule.useCallback
local UseEffectOnMountFunction = require(Parent.RoactUtils).Hooks.useEffectOnMount
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local EventNamesModule = require(AppChat.Analytics.EventNames)
local UIBloxModule = require(Parent.UIBlox)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseLayerCollectorFunction = UIBloxModule.Core.Layout.LayerCollector.useLayerCollector
local PartialModalModule = require(script.Parent.PartialModal)
local Data = {
	conversationId = "",
	titleKey = "Feature.Chat.Heading.ExpressiveChat",
	bodyKey = "Feature.Chat.Description.ExpressiveChatLearnMore",
	cancelAlertKey = "CommonUI.Features.Action.Close",
	onDismissed = function() end
}

return MemoFunction(function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseStyleFunction (copy), UseScreenSizeFunction (copy), UseLayerCollectorFunction (copy), UseAnalyticsModule (copy), UseEffectOnMountFunction (copy), EventNamesModule (copy), UseCallbackFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), PartialModalModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local UseStyleResult = UseStyleFunction()
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseLayerCollectorResult = UseLayerCollectorFunction()
	
	if UseLayerCollectorResult and UseLayerCollectorResult.absoluteSize then
		UseScreenSizeResult = UseLayerCollectorResult.absoluteSize
	end
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	UseEffectOnMountFunction(function()
		-- upvalues: UseAnalyticsModuleResult (copy), EventNamesModule (upval), UnionResult (copy)
		if UseAnalyticsModuleResult then
			UseAnalyticsModuleResult.fireAnalyticsEvent(EventNamesModule.ConversationLearnMoreDialogRendered, { conversationId = UnionResult.conversationId })
		end
	end)
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseAnalyticsModuleResult (copy), EventNamesModule (upval), UnionResult (copy)
		if UseAnalyticsModuleResult then
			UseAnalyticsModuleResult.fireAnalyticsEvent(EventNamesModule.ConversationLearnMoreDialogDismissed, { conversationId = UnionResult.conversationId })
		end
		UnionResult.onDismissed()
	end, {
		UseAnalyticsModuleResult,
		UnionResult.conversationId,
		UnionResult.onDismissed
	})
	local UseLocalizationResult = UseLocalizationFunction({
		titleText = UnionResult.titleKey,
		bodyText = UnionResult.bodyKey,
		cancelAlertText = UnionResult.cancelAlertKey
	})
	
	return ReactModule.createElement(PartialModalModule, {
		titleText = UseLocalizationResult.titleText,
		bodyText = UseLocalizationResult.bodyText,
		cancelAlertText = UseLocalizationResult.cancelAlertText,
		screenSize = UseScreenSizeResult,
		onDismissed = UseCallbackResult,
		style = UseStyleResult
	})
end)