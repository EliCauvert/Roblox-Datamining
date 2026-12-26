-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Actions = Parent.State.Actions
local Parent1 = Parent.Parent
local FriendsMenuModule = require(Parent1.FriendsMenu)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local InviteFriendContext = FriendsMenuModule.InviteFriendContext
local InviteStatus = FriendsMenuModule.InviteStatus
local GameInviteDependenciesModule = require(Parent.GameInviteDependencies)
local GameInviteAnalyticsManagerModule = require(Parent.analytics.GameInviteAnalyticsManager)
local SpacedSenderModule = require(Parent.utils.spacedSender)
local ThrottleFunction = require(Parent1.NotificationsCommon).Throttle
local GetOwnedVipServerIdModule = require(Parent.utils.getOwnedVipServerId)
local GetVipServerFriendsAllowedStoreModule = require(Parent.Stores.getVipServerFriendsAllowedStore)
local AddPrivateServerMemberConfirmationContainerModule = require(Parent.Components.AddPrivateServerMemberConfirmation.AddPrivateServerMemberConfirmationContainer)
local InGamePrivateServersInvitesExperimentation = require(Parent1.SocialExperiments).InGamePrivateServersInvitesExperimentation
local ReceivedUserInviteStatusModule = require(Actions.ReceivedUserInviteStatus)
local NetworkImpl = GameInviteDependenciesModule.networkImpl
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local PostSendExperienceInviteModule = require(Parent.Requests.PostSendExperienceInvite)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseSignalStateFunction = require(Parent1.SignalsReact).useSignalState
local SharedFlagsModule = require(Parent1.SharedFlags)
local GetFFlagFriendsMenuDummyLoadingFriendsFixFunction = SharedFlagsModule.GetFFlagFriendsMenuDummyLoadingFriendsFix
local FFlagUseSignalsForGameInvitesStatus = SharedFlagsModule.FFlagUseSignalsForGameInvitesStatus
local GetGameInvitesStatusStore = if FFlagUseSignalsForGameInvitesStatus then require(Parent1.NotificationsCommon).GetGameInvitesStatusStore else nil

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), FFlagUseSignalsForGameInvitesStatus (copy), UseSignalStateFunction (copy), GetGameInvitesStatusStore (copy), UseSelectorFunction (copy), GetFFlagFriendsMenuDummyLoadingFriendsFixFunction (copy), InviteStatus (copy), ReceivedUserInviteStatusModule (copy), GameInviteAnalyticsManagerModule (copy), PostSendExperienceInviteModule (copy), NetworkImpl (copy), SpacedSenderModule (copy), Players (copy), ThrottleFunction (copy), InGamePrivateServersInvitesExperimentation (copy), GetOwnedVipServerIdModule (copy), GetVipServerFriendsAllowedStoreModule (copy), AddPrivateServerMemberConfirmationContainerModule (copy), InviteFriendContext (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseRefResult = ReactModule.useRef(0)
	local UseSignalStateResult = if FFlagUseSignalsForGameInvitesStatus then UseSignalStateFunction(GetGameInvitesStatusStore(false).getGameInvitesStatus) else UseSelectorFunction(function(p2)
		return p2.GameInvitesStatus
	end)
	
	local function GetMaxRecipientRowNum()
		-- upvalues: UseRefResult (copy)
		return UseRefResult.current
	end
	
	local ThrottleResult = ThrottleFunction(function(Recipient_user_id, Recipient_row_number: number)
		-- upvalues: UseRefResult (copy), GetFFlagFriendsMenuDummyLoadingFriendsFixFunction (upval), UseSignalStateResult (copy), InviteStatus (upval), p1 (copy), FFlagUseSignalsForGameInvitesStatus (upval), GetGameInvitesStatusStore (upval), UseDispatchResult (copy), ReceivedUserInviteStatusModule (upval), GameInviteAnalyticsManagerModule (upval), PostSendExperienceInviteModule (upval), NetworkImpl (upval), SpacedSenderModule (upval), Players (upval)
		UseRefResult.current = math.max(Recipient_row_number, UseRefResult.current)
		
		if GetFFlagFriendsMenuDummyLoadingFriendsFixFunction() and (not Recipient_user_id or Recipient_user_id == "" or not tonumber(Recipient_user_id) or tonumber(Recipient_user_id) == 0) then return end
		if UseSignalStateResult[Recipient_user_id] and (UseSignalStateResult[Recipient_user_id] ~= InviteStatus.Failed or UseSignalStateResult[Recipient_user_id] == InviteStatus.Pending) then return end
		local Text = nil
		Text = if p1.isCoreScript then tostring(game.PlaceId) else p1.rootPlaceId or tostring(game.PlaceId)
		
		if Text == "0" then
			warn("Game Invite failed to send. Cannot send invite to unpublished Place.")
			
			if FFlagUseSignalsForGameInvitesStatus then
				GetGameInvitesStatusStore(false).receivedUserInviteStatus(Recipient_user_id, InviteStatus.Failed)
			else
				UseDispatchResult(ReceivedUserInviteStatusModule(Recipient_user_id, InviteStatus.Failed))
			end
		else
			local IsNotLaunchDataMatch: boolean = p1.launchData ~= nil and p1.launchData ~= ""
			local IsNotPromptMessageMatch: boolean = p1.promptMessage ~= nil and p1.promptMessage ~= ""
			local IsNotInviteMessageIdMatch: boolean = p1.inviteMessageId ~= nil and p1.inviteMessageId ~= ""
			GameInviteAnalyticsManagerModule:sendGameInviteModalEvent(p1.trigger, {
				action_type = GameInviteAnalyticsManagerModule.ActionType.InviteTriggered,
				is_launch_data_provided = IsNotLaunchDataMatch,
				is_prompt_customized = IsNotPromptMessageMatch,
				is_invite_message_id_provided = IsNotInviteMessageIdMatch,
				recipient_user_id = Recipient_user_id,
				recipient_row_number = Recipient_row_number
			})
			
			if FFlagUseSignalsForGameInvitesStatus then
				GetGameInvitesStatusStore(false).receivedUserInviteStatus(Recipient_user_id, InviteStatus.Pending)
			else
				UseDispatchResult(ReceivedUserInviteStatusModule(Recipient_user_id, InviteStatus.Pending))
			end
			SpacedSenderModule.send(function()
				-- upvalues: PostSendExperienceInviteModule (upval), NetworkImpl (upval), Recipient_user_id (copy), Text (ref), p1 (upval)
				return PostSendExperienceInviteModule(NetworkImpl, Recipient_user_id, Text, p1.trigger, p1.inviteMessageId, p1.launchData)
			end):andThen(function(Result)
				-- upvalues: Players (upval), Recipient_user_id (copy), GameInviteAnalyticsManagerModule (upval), p1 (upval), FFlagUseSignalsForGameInvitesStatus (upval), GetGameInvitesStatusStore (upval), InviteStatus (upval), UseDispatchResult (upval), ReceivedUserInviteStatusModule (upval)
				GameInviteAnalyticsManagerModule:onActivatedInviteSent(Players.LocalPlayer.UserId, Result.conversationId, { Recipient_user_id }, p1.rootPlaceId, p1.universeId)
				
				if FFlagUseSignalsForGameInvitesStatus then
					GetGameInvitesStatusStore(false).receivedUserInviteStatus(Recipient_user_id, InviteStatus.Success)
				else
					UseDispatchResult(ReceivedUserInviteStatusModule(Recipient_user_id, InviteStatus.Success))
				end
			end, function()
				-- upvalues: GameInviteAnalyticsManagerModule (upval), p1 (upval), IsNotLaunchDataMatch (copy), IsNotPromptMessageMatch (copy), IsNotInviteMessageIdMatch (copy), Recipient_user_id (copy), Recipient_row_number (copy), FFlagUseSignalsForGameInvitesStatus (upval), GetGameInvitesStatusStore (upval), InviteStatus (upval), UseDispatchResult (upval), ReceivedUserInviteStatusModule (upval)
				GameInviteAnalyticsManagerModule:sendGameInviteModalEvent(p1.trigger, {
					action_type = GameInviteAnalyticsManagerModule.ActionType.InviteFailure,
					is_launch_data_provided = IsNotLaunchDataMatch,
					is_prompt_customized = IsNotPromptMessageMatch,
					is_invite_message_id_provided = IsNotInviteMessageIdMatch,
					recipient_user_id = Recipient_user_id,
					recipient_row_number = Recipient_row_number
				})
				
				if FFlagUseSignalsForGameInvitesStatus then
					GetGameInvitesStatusStore(false).receivedUserInviteStatus(Recipient_user_id, InviteStatus.Failed)
				else
					UseDispatchResult(ReceivedUserInviteStatusModule(Recipient_user_id, InviteStatus.Failed))
				end
			end)
		end
	end)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: InGamePrivateServersInvitesExperimentation (upval), GetOwnedVipServerIdModule (upval), UseStateResult2 (copy)
		if not InGamePrivateServersInvitesExperimentation.isInTreatment() then return end
		local Flag = true
		GetOwnedVipServerIdModule():andThen(function(Result)
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if Flag then
				UseStateResult2(Result)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = false
		end
	end, {})
	local Element = if UseStateResult1 == nil then nil else ReactModule.createElement(AddPrivateServerMemberConfirmationContainerModule, {
		vipServerId = UseStateResult1.vipServerId,
		userId = UseStateResult1.userId,
		onAdded = function()
			-- upvalues: UseStateResult2_1 (copy), ThrottleResult (copy), UseStateResult1 (copy)
			UseStateResult2_1(nil)
			ThrottleResult(UseStateResult1.userId, UseStateResult1.rowNum)
		end,
		onClose = function()
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(nil)
		end
	})
	local Data = {
		inviteSingleFriend = function(UserId, RowNum)
			-- upvalues: UseStateResult (copy), GetVipServerFriendsAllowedStoreModule (upval), UseStateResult1 (copy), UseStateResult2_1 (copy), ThrottleResult (copy)
			local Number: number? = tonumber(UserId)
			
			if UseStateResult == nil or Number == nil or not GetVipServerFriendsAllowedStoreModule(false).needsMemberAdd(UseStateResult, Number) then
				ThrottleResult(UserId, RowNum)
				
				return
			end
			if UseStateResult1 == nil then
				UseStateResult2_1({
					vipServerId = UseStateResult,
					userId = UserId,
					rowNum = RowNum
				})
			end
		end,
		getMaxRecipientRowNum = GetMaxRecipientRowNum
	}
	
	if InGamePrivateServersInvitesExperimentation.isInTreatment() then
		return ReactModule.createElement(InviteFriendContext.Provider, { value = Data }, p1.children, Element)
	else
		return ReactModule.createElement(InviteFriendContext.Provider, { value = Data }, p1.children)
	end
end