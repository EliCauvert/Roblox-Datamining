local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LuaAppNavigationContextModule = require(AppChat.LuaAppNavigationContext)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEventsModule = require(script:FindFirstAncestor("ChatLanding").ChatLandingTelemetryEvents)
local GetAppChatCommunitiesVisualConfigModule = require(AppChat.Utils.getAppChatCommunitiesVisualConfig)
local IconName = FoundationModule.Enums.IconName
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local CustomConversationListRowModule = require(script.Parent.CustomConversationListRow.CustomConversationListRow)
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)

function ConversationGroupsEntryContainer(p1)
	-- upvalues: GetAppChatCommunitiesVisualConfigModule (copy), UseLocalizationFunction (copy), ReactModule (copy), LuaAppNavigationContextModule (copy), UseTelemetryModule (copy), ChatLandingTelemetryLayerModule (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), ChatLandingTelemetryEventsModule (copy), CustomConversationListRowModule (copy), IconName (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		createAndExploreGroupsText = "Feature.SocialTab.Label.CreateAndExploreGroups",
		groupsText = GetAppChatCommunitiesVisualConfigModule().label
	})
	local UseContextResult = ReactModule.useContext(LuaAppNavigationContextModule)
	local UseTelemetryModuleResult = UseTelemetryModule(ChatLandingTelemetryLayerModule.Context)
	
	return ReactModule.createElement(CustomConversationListRowModule, {
		key = "ConversationGroupsEntry",
		entryHeight = p1.entryHeight,
		entryIcon = IconName.ThreePeople,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval), UseContextResult (copy)
			UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatLandingGroupsBtnClicked, {})
			UseContextResult.navigateToGroups()
		end, { UseTelemetryModuleResult, UseContextResult }),
		subTitleText = UseLocalizationResult.createAndExploreGroupsText,
		titleText = UseLocalizationResult.groupsText,
		testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatLandingConversationListHeader("communities") else nil
	})
end

return ConversationGroupsEntryContainer