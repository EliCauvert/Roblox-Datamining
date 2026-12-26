-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local HttpService = game:GetService("HttpService")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local ToastNotificationModule = require(Parent.ToastNotification)
local Default = require(Parent.ToastNotificationsProtocol).ToastNotificationProtocol.default
local NotificationGroups = ToastNotificationModule.NotificationGroups
local UseIsChatEnabledModule = require(AppChat.Hooks.useIsChatEnabled)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ShouldHideFriendsChatToastModule = require(script.Parent.shouldHideFriendsChatToast)
local LifecycleEvents = ToastNotificationModule.LifecycleEvents
local NotificationTypeEnum = ToastNotificationModule.ToastNotificationTypeModule.NotificationTypeEnum
local ShowNotificationSnoozeMenuSignal = ToastNotificationModule.Signals.ShowNotificationSnoozeMenuSignal
local DismissNotificationSnoozeMenuSignal = ToastNotificationModule.Signals.DismissNotificationSnoozeMenuSignal
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction = SharedFlagsModule.GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local FFlagAppChatToastChatTerminologyFixEnabled = SharedFlagsModule.FFlagAppChatToastChatTerminologyFixEnabled
local FFlagAppChatEnableReactions = SharedFlagsModule.FFlagAppChatEnableReactions
local Data = {
	hideAllChatToasts = false,
	isAppChatVisible = false,
	isInExperience = false,
	navigateToChat = function() end
}

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseLocalizationFunction (copy), FFlagAppChatToastChatTerminologyFixEnabled (copy), UniversalAppPolicyModule (copy), GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction (copy), UseIsChatEnabledModule (copy), ReactModule (copy), LifecycleEvents (copy), NotificationTypeEnum (copy), HttpService (copy), Default (copy), ShowNotificationSnoozeMenuSignal (copy), NotificationGroups (copy), FFlagAppChatEnableReactions (copy), ShouldHideFriendsChatToastModule (copy), DismissNotificationSnoozeMenuSignal (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseLocalizationResult = UseLocalizationFunction({
		snoozeDescription = "Feature.Chat.Description.SnoozeDescription",
		snoozeTitle = if FFlagAppChatToastChatTerminologyFixEnabled then if UniversalAppPolicyModule.getAppFeaturePolicies().getCanSeeChatTerminology() then "Feature.Chat.Label.MuteInGameChatToastNotifications" else "Feature.Chat.Label.MuteInGamePartyToastNotifications" else "Feature.Chat.Label.MuteInGameChatToastNotifications"
	})
	local IsAppChatVisible = if GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction() then JoinResult.isAppChatVisible else JoinResult.hideAllChatToasts
	local CanSeeChatTab = UniversalAppPolicyModule.getAppFeaturePolicies().getCanSeeChatTab()
	local UseIsChatEnabledModuleResult = UseIsChatEnabledModule()
	local IsAppChatVisible1 = IsAppChatVisible or not UseIsChatEnabledModuleResult
	ReactModule.useEffect(function()
		-- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), Default (upval), JoinResult (copy), ShowNotificationSnoozeMenuSignal (upval), UseLocalizationResult (copy), NotificationGroups (upval)
		local RegisterResult = LifecycleEvents:RegisterCallback(LifecycleEvents.ToastEvents.UserAction, NotificationTypeEnum.ChatNewMessage, function(p2)
			-- upvalues: HttpService (upval), Default (upval), JoinResult (upval), ShowNotificationSnoozeMenuSignal (upval), UseLocalizationResult (upval), NotificationGroups (upval)
			if p2 and p2.userActionType == "click" and p2.notificationData and p2.visualItem and p2.visualItem.eventName == "ChatMessageBody" and p2.visualItem.actionEventParams then
				local Data = HttpService:JSONDecode(p2.visualItem.actionEventParams)
				Default:dismissNotification(p2.notificationData.id)
				JoinResult.navigateToChat(Data.conversationId)
			end
			if p2 and p2.userActionType == "click" and p2.notificationData and p2.visualItem and p2.visualItem.eventName == "ChatMessageSnoozeSingleMetaAction" then
				ShowNotificationSnoozeMenuSignal:fire({
					context = "Toast",
					description = UseLocalizationResult.snoozeDescription,
					notificationType = NotificationGroups.ChatMessageGroup,
					title = UseLocalizationResult.snoozeTitle
				})
			end
		end)
		
		return function()
			-- upvalues: RegisterResult (copy)
			RegisterResult()
		end
	end, { JoinResult.navigateToChat, UseLocalizationResult })
	ReactModule.useEffect(function()
		-- upvalues: FFlagAppChatEnableReactions (upval), LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), Default (upval), JoinResult (copy), ShowNotificationSnoozeMenuSignal (upval), UseLocalizationResult (copy), NotificationGroups (upval)
		if FFlagAppChatEnableReactions then
			return LifecycleEvents:RegisterCallback(LifecycleEvents.ToastEvents.UserAction, NotificationTypeEnum.ChatMessageReaction, function(p2)
				-- upvalues: HttpService (upval), Default (upval), JoinResult (upval), ShowNotificationSnoozeMenuSignal (upval), UseLocalizationResult (upval), NotificationGroups (upval)
				if p2 == nil or p2.userActionType ~= "click" or p2.visualItem == nil then return end
				local EventName = p2.visualItem.eventName
				local ActionEventParams = p2.visualItem.actionEventParams
				
				if EventName == "ChatMessageReactionBody" and p2.notificationData and ActionEventParams then
					local Success, Result = pcall(HttpService.JSONDecode, HttpService, ActionEventParams)
					
					if Success and type(Result) == "table" and type(Result.conversationId) == "string" then
						Default:dismissNotification(p2.notificationData.id)
						JoinResult.navigateToChat(Result.conversationId)
					end
				elseif EventName == "ChatMessageReactionSnoozeSingleMetaAction" then
					ShowNotificationSnoozeMenuSignal:fire({
						context = "Toast",
						description = UseLocalizationResult.snoozeDescription,
						notificationType = NotificationGroups.ChatMessageGroup,
						title = UseLocalizationResult.snoozeTitle
					})
				end
			end)
		else
			return nil
		end
	end, { JoinResult.navigateToChat, UseLocalizationResult })
	ReactModule.useEffect(function()
		-- upvalues: Default (upval), NotificationTypeEnum (upval), FFlagAppChatEnableReactions (upval), JoinResult (copy), ShouldHideFriendsChatToastModule (upval), IsAppChatVisible1 (ref), CanSeeChatTab (copy)
		local ListenToDisplayNotificationResult = Default:listenToDisplayNotification(function(p2)
			-- upvalues: NotificationTypeEnum (upval), FFlagAppChatEnableReactions (upval), JoinResult (upval), ShouldHideFriendsChatToastModule (upval), IsAppChatVisible1 (upval), CanSeeChatTab (upval), Default (upval)
			if p2.notificationType == NotificationTypeEnum.ChatNewMessage or FFlagAppChatEnableReactions and p2.notificationType == NotificationTypeEnum.ChatMessageReaction then
				local ShouldHideFriendsChatToastModule1 = JoinResult.visibleFriendsConversationId ~= nil and ShouldHideFriendsChatToastModule(p2, JoinResult.visibleFriendsConversationId)
				
				if IsAppChatVisible1 or not CanSeeChatTab or ShouldHideFriendsChatToastModule1 then
					Default:dismissNotification(p2.notificationId)
				end
			end
		end)
		
		return function()
			-- upvalues: ListenToDisplayNotificationResult (copy)
			ListenToDisplayNotificationResult:Disconnect()
		end
	end, {
		IsAppChatVisible1,
		CanSeeChatTab,
		JoinResult.visibleFriendsConversationId
	})
	
	if GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction() then
		ReactModule.useEffect(function()
			-- upvalues: JoinResult (copy), DismissNotificationSnoozeMenuSignal (upval)
			if not JoinResult.isAppChatVisible and DismissNotificationSnoozeMenuSignal then
				DismissNotificationSnoozeMenuSignal:fire()
			end
		end, { JoinResult.isAppChatVisible })
	end
end