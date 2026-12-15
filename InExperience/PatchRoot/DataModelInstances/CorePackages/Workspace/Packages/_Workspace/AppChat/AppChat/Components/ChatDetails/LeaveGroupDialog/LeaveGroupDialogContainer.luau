local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local UseCallbackFunction = ReactModule.useCallback
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseEffectOnMountFunction = require(Parent.RoactUtils).Hooks.useEffectOnMount
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseStateFunction = ReactModule.useState
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local ChatDetailsTelemetryEventsModule = require(AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents)
local ChatDialogTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local ResponseIndicator = require(AppChat.SocialLibraries).Components.ResponseIndicator
local LeaveGroupDialogModule = require(script.Parent.LeaveGroupDialog)
local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local UseConversationSelectorModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Hooks.useConversationSelector) else nil

local function selectLeaveGroupDetails(p1)
	-- upvalues: GetFFlagIsSquadEnabledFunction (copy)
	return {
		conversationTitle = if p1 then p1.title else nil,
		hasGroupUp = if GetFFlagIsSquadEnabledFunction() and p1 then p1.hasGroupUp else nil
	}
end

local function conversationSelectionEquals(p1, p2): boolean
	return p1.conversationTitle == p2.conversationTitle and p1.hasGroupUp == p2.hasGroupUp
end

local config = {
	isRooted = false,
	titleKey = "Feature.Chat.Heading.LeaveGroup",
	cancelKey = "Feature.Chat.Action.Stay",
	confirmKey = "Feature.Chat.Action.Leave",
	failureTitleKey = "Feature.Chat.Heading.FailedToLeaveGroup",
	failureButtonKey = "Feature.Chat.Action.Confirm",
	onModalClose = function() end,
	onLeaveSuccess = function() end,
	bodyKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Message.LeaveGroup.V2" else "Feature.Chat.Message.LeaveGroup",
	failureBodyKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Message.FailedToLeaveGroup.V2" else "Feature.Chat.Message.FailedToLeaveGroup"
}

function LeaveGroupDialogContainer(p1)
	-- upvalues: CryoModule (copy), config (copy), UseStateFunction (copy), UseTelemetryModule (copy), ChatDialogTelemetryLayerModule (copy), UseEffectOnMountFunction (copy), ChatDetailsTelemetryEventsModule (copy), UseDispatchFunction (copy), UseCallbackFunction (copy), AppChatNetworkingModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), UseConversationSelectorModule (copy), selectLeaveGroupDetails (copy), conversationSelectionEquals (copy), UseSelectorFunction (copy), GetFFlagIsSquadEnabledFunction (copy), RemovedConversationModule (copy), UseLocalizationFunction (copy), ReactModule (copy), LeaveGroupDialogModule (copy), ResponseIndicator (copy)
	local JoinResult = CryoModule.Dictionary.join(config, p1)
	local UseStateResult, UseStateResult2 = UseStateFunction(true)
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	local UseStateResult3, UseStateResult2_2 = UseStateFunction(false)
	local UseTelemetryModuleResult = UseTelemetryModule(ChatDialogTelemetryLayerModule.Context)
	UseEffectOnMountFunction(function()
		-- upvalues: UseTelemetryModuleResult (copy), ChatDetailsTelemetryEventsModule (upval)
		UseTelemetryModuleResult.emit(ChatDetailsTelemetryEventsModule.LeaveGroupDialogRendered, {})
	end)
	local UseDispatchResult = UseDispatchFunction()
	local UseCallbackResult = UseCallbackFunction(function(p2, p3)
		-- upvalues: UseDispatchResult (copy), AppChatNetworkingModule (upval)
		return UseDispatchResult(AppChatNetworkingModule.rodux.RemoveUserFromConversation.API(p3, p2))
	end, { UseDispatchResult })
	local config1 = nil
	
	if FFlagAppChatUseSignalsForConversationsModule then
		local UseConversationSelectorModuleResult = UseConversationSelectorModule(JoinResult.conversationId, selectLeaveGroupDetails, conversationSelectionEquals)
		config1 = {
			localUserId = UseSelectorFunction(function(p2)
				return p2.LocalUserId
			end),
			conversationTitle = UseConversationSelectorModuleResult.conversationTitle,
			hasGroupUp = UseConversationSelectorModuleResult.hasGroupUp
		}
	else
		config1 = UseSelectorFunction(function(p2)
			-- upvalues: JoinResult (copy), GetFFlagIsSquadEnabledFunction (upval)
			local Conversation = p2.ChatAppReducer.Conversations[JoinResult.conversationId] or { title = nil, hasGroupUp = nil }
			
			return {
				localUserId = p2.LocalUserId,
				conversationTitle = Conversation.title,
				hasGroupUp = if GetFFlagIsSquadEnabledFunction() then Conversation.hasGroupUp else nil
			}
		end)
	end
	local UseCallbackResult1 = UseCallbackFunction(function(): boolean
		-- upvalues: UseStateResult2_1 (copy), UseStateResult2 (copy), UseTelemetryModuleResult (copy), ChatDetailsTelemetryEventsModule (upval), JoinResult (copy), UseCallbackResult (copy), config1 (ref), UseDispatchResult (copy), RemovedConversationModule (upval), UseStateResult2_2 (copy)
		UseStateResult2_1(true)
		UseStateResult2(false)
		UseTelemetryModuleResult.emit(ChatDetailsTelemetryEventsModule.LeaveGroupDialogLeaveClicked, {})
		
		if JoinResult.conversationId then
			UseCallbackResult(config1.localUserId, JoinResult.conversationId):andThen(function()
				-- upvalues: JoinResult (upval), UseDispatchResult (upval), RemovedConversationModule (upval)
				if JoinResult.isRooted then
					UseDispatchResult(RemovedConversationModule(JoinResult.conversationId))
				end
				JoinResult.onModalClose()
				JoinResult.onLeaveSuccess()
			end):catch(function()
				-- upvalues: UseStateResult2_1 (upval), UseStateResult2 (upval), UseStateResult2_2 (upval)
				UseStateResult2_1(false)
				UseStateResult2(true)
				UseStateResult2_2(true)
			end)
		end
		return true
	end, {
		config1.localUserId, config1.hasGroupUp, JoinResult.conversationId,
		JoinResult.isRooted, JoinResult.onModalClose, JoinResult.onLeaveSuccess,
		UseDispatchResult, UseCallbackResult, UseTelemetryModuleResult
	})
	local UseCallbackResult2 = UseCallbackFunction(function(...)
		-- upvalues: UseTelemetryModuleResult (copy), ChatDetailsTelemetryEventsModule (upval), JoinResult (copy)
		UseTelemetryModuleResult.emit(ChatDetailsTelemetryEventsModule.LeaveGroupDialogStayClicked, {})
		JoinResult.onModalClose(...)
	end, {
		JoinResult.onModalClose,
		JoinResult.conversationId,
		UseTelemetryModuleResult
	})
	local UseLocalizationResult = UseLocalizationFunction({
		titleText = JoinResult.titleKey,
		cancelText = JoinResult.cancelKey,
		confirmText = JoinResult.confirmKey,
		bodyText = JoinResult.bodyKey,
		failureTitleText = JoinResult.failureTitleKey,
		failureBodyText = {
			JoinResult.failureBodyKey,
			CONVERSATION_TITLE = config1.conversationTitle
		},
		failureButtonText = JoinResult.failureButtonKey
	})
	
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) }, {
		LeaveGroupDialog = UseStateResult and ReactModule.createElement(LeaveGroupDialogModule, CryoModule.Dictionary.join(JoinResult, UseLocalizationResult, config1, {
			onActivated = UseCallbackResult1,
			displayFailed = UseStateResult3,
			onModalClose = UseCallbackResult2
		})),
		ResponseIndicator = UseStateResult1 and ReactModule.createElement(ResponseIndicator, {
			soakAreaTransparency = 0.8,
			soakAreaColor3 = Color3.fromRGB(25, 25, 25)
		})
	})
end

return MemoFunction(LeaveGroupDialogContainer)