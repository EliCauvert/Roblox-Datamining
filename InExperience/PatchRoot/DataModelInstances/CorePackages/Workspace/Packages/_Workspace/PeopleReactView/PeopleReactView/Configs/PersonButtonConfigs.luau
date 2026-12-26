-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local PeopleServiceModule = require(Parent.PeopleService)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.Signals)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local UseSignalStateFunction = SignalsReactModule.useSignalState
local UseDeviceOrientationFunction = RobloxAppHooksModule.useDeviceOrientation
local ConstantsModule = require(PeopleReactView.Constants)
local ConstantsService = PeopleServiceModule.getService("Constants")
local FlagsService = PeopleServiceModule.getService("Flags")
local GetFFlagNewPeopleButtonOrderFunction = FlagsService.GetFFlagNewPeopleButtonOrder
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagAddPeoplePageCardLayoutFunction = FlagsService.GetFFlagAddPeoplePageCardLayout
local FFlagStandardizeSafetyIcon = require(Parent.SharedFlags).FFlagStandardizeSafetyIcon
local FFlagPeopleListButtonOverflowModule = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)

local function getPlaySessionId()
	-- upvalues: RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy)
	if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		return RbxAnalyticsService:GetPlaySessionId()
	else
		return ""
	end
end

return function(UserId, Enabled)
	-- upvalues: PeopleServiceModule (copy), UseDeviceOrientationFunction (copy), RobloxAppEnumsModule (copy), FFlagPeopleListButtonOverflowModule (copy), UseLocalizationFunction (copy), ConstantsModule (copy), ReactModule (copy), Players (copy), getPlaySessionId (copy), UseSignalStateFunction (copy), GetFFlagAddPeoplePageCardLayoutFunction (copy), ConstantsService (copy), GetFFlagNewPeopleButtonOrderFunction (copy), ButtonVariant (copy), FFlagStandardizeSafetyIcon (copy), GuiService (copy)
	local PeopleVoiceChatStoreService = PeopleServiceModule.getService("PeopleVoiceChatStore")
	local PeopleReportAbuseMenuService = PeopleServiceModule.getService("PeopleReportAbuseMenu")
	local PeopleAnalyticsManagerService = PeopleServiceModule.getService("PeopleAnalyticsManager")
	local SettingsHubService = PeopleServiceModule.getService("SettingsHubService")
	local FriendStatusStoreService = PeopleServiceModule.getService("FriendStatusStore")
	local PeopleBlockStatusStoreService = PeopleServiceModule.getService("PeopleBlockStatusStore")
	local PeopleUtilityService = PeopleServiceModule.getService("PeopleUtility")
	local IsUseDeviceOrientationResultMatch: boolean = UseDeviceOrientationFunction() == RobloxAppEnumsModule.DeviceOrientationMode.Portrait or FFlagPeopleListButtonOverflowModule and Enabled == true
	local UseLocalizationResult = UseLocalizationFunction({
		requestSent = ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.REQUEST_SENT,
		friend = ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.FRIEND,
		addFriend = ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.ADD_FRIEND,
		unblock = ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.LOCALIZED_STRINGS.UNBLOCK
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseLocalizationResult (copy)
		return {
			isFriend = UseLocalizationResult.friend,
			addPerson = UseLocalizationResult.addFriend,
			requestSent = UseLocalizationResult.requestSent
		}
	end, { UseLocalizationResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UserId (copy), Players (upval)
		return if UserId then Players:GetPlayerByUserId(UserId) else nil
	end, { UserId })
	local UseMemoResult2 = ReactModule.useMemo(getPlaySessionId, {})
	local PlayerMuteState = PeopleVoiceChatStoreService.getPlayerMuteState(UserId)
	local PlayerAnimatedIcon = PeopleVoiceChatStoreService.getPlayerAnimatedIcon(UserId)
	local PlayerIsLocalMuted = PeopleVoiceChatStoreService.getPlayerIsLocalMuted(UserId)
	local UseSignalStateResult = UseSignalStateFunction(PeopleVoiceChatStoreService.getPlayerShouldShowMuteButton(UserId))
	local UseSignalStateResult1 = UseSignalStateFunction(FriendStatusStoreService.getShouldShowFriendButton(UserId, UseMemoResult1))
	local UseMemoResult3 = if GetFFlagAddPeoplePageCardLayoutFunction() then ReactModule.useMemo(function()
		-- upvalues: FriendStatusStoreService (copy), UserId (copy)
		return FriendStatusStoreService.getFriendStatus(UserId)
	end, { UserId }) else FriendStatusStoreService.getFriendStatus(UserId)
	local UseMemoResult4 = if GetFFlagAddPeoplePageCardLayoutFunction() then ReactModule.useMemo(function()
		-- upvalues: FriendStatusStoreService (copy), UserId (copy), UseMemoResult (copy)
		return FriendStatusStoreService.getFriendButtonText(UserId, UseMemoResult)
	end, { UserId, UseMemoResult }) else FriendStatusStoreService.getFriendButtonText(UserId, UseMemoResult)
	local UseMemoResult5 = if GetFFlagAddPeoplePageCardLayoutFunction() then ReactModule.useMemo(function()
		-- upvalues: FriendStatusStoreService (copy), UserId (copy)
		return FriendStatusStoreService.getFriendButtonVariant(UserId)
	end, { UserId }) else FriendStatusStoreService.getFriendButtonVariant(UserId)
	local UseSignalStateResult2 = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: UserId (copy), PeopleBlockStatusStoreService (copy)
		return if UserId then PeopleBlockStatusStoreService.getPlayerBlockStatus(UserId) else nil
	end, { UserId })))
	local UseMemoResult6 = ReactModule.useMemo(function()
		-- upvalues: PeopleUtilityService (copy), UseMemoResult1 (copy), UserId (copy)
		return PeopleUtilityService.showPersonButtons(UseMemoResult1, UserId)
	end, { UserId })
	
	return (ReactModule.useMemo(function()
		-- upvalues: ConstantsService (upval), PlayerAnimatedIcon (copy), PlayerMuteState (copy), UseSignalStateResult (copy), PeopleAnalyticsManagerService (copy), UserId (copy), PlayerIsLocalMuted (copy), GetFFlagAddPeoplePageCardLayoutFunction (upval), PeopleVoiceChatStoreService (copy), GetFFlagNewPeopleButtonOrderFunction (upval), UseSignalStateResult2 (copy), UseLocalizationResult (copy), ConstantsModule (upval), UseMemoResult6 (copy), UseMemoResult1 (copy), PeopleBlockStatusStoreService (copy), ButtonVariant (upval), IsUseDeviceOrientationResultMatch (copy), UseMemoResult4 (copy), UseMemoResult3 (copy), UseMemoResult5 (copy), UseSignalStateResult1 (copy), FriendStatusStoreService (copy), FFlagStandardizeSafetyIcon (upval), PeopleReportAbuseMenuService (copy), GuiService (upval), UseMemoResult2 (copy), SettingsHubService (copy)
		local List = {}
		local Data = {
			isBuilderIcon = false,
			id = ConstantsService.PERSON_BUTTONS.MUTE_PLAYER,
			animatedIcon = PlayerAnimatedIcon,
			buttonState = PlayerMuteState,
			shouldShow = function()
				-- upvalues: UseSignalStateResult (upval)
				return UseSignalStateResult
			end,
			onActivated = function(p1)
				-- upvalues: PeopleAnalyticsManagerService (upval), UserId (upval), PlayerIsLocalMuted (upval), GetFFlagAddPeoplePageCardLayoutFunction (upval), PeopleVoiceChatStoreService (upval)
				PeopleAnalyticsManagerService:trackToggleMutePlayer(UserId, PlayerIsLocalMuted(false), if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else nil)
				PeopleVoiceChatStoreService.togglePlayerMute(UserId)
			end,
			layoutOrder = if GetFFlagNewPeopleButtonOrderFunction() then 30 else 10,
			isGrayedOut = PlayerIsLocalMuted
		}
		
		if GetFFlagAddPeoplePageCardLayoutFunction() then
			List[ConstantsService.PERSON_BUTTONS.MUTE_PLAYER] = Data
		else
			table.insert(List, Data)
		end
		local Data1 = {
			isBuilderIcon = true,
			id = ConstantsService.PERSON_BUTTONS.BLOCK_PLAYER,
			text = if UseSignalStateResult2 then UseLocalizationResult.unblock else nil,
			onIcon = if UseSignalStateResult2 then nil else ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.ICON.BLOCK_NEW,
			shouldShow = function()
				-- upvalues: UseMemoResult6 (upval)
				return UseMemoResult6
			end,
			onActivated = function(p1)
				-- upvalues: UseMemoResult1 (upval), UseSignalStateResult2 (upval), PeopleBlockStatusStoreService (upval), GetFFlagAddPeoplePageCardLayoutFunction (upval)
				if UseMemoResult1 then
					if UseSignalStateResult2 then
						PeopleBlockStatusStoreService.unblockPlayer(UseMemoResult1, if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else nil)
						
						return
					end
					PeopleBlockStatusStoreService.blockPlayer(UseMemoResult1, if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else nil)
				end
			end,
			buttonVariant = if UseSignalStateResult2 then ButtonVariant.Subtle else nil,
			layoutOrder = if GetFFlagNewPeopleButtonOrderFunction() then 10 else 40
		}
		
		if GetFFlagAddPeoplePageCardLayoutFunction() then
			List[ConstantsService.PERSON_BUTTONS.BLOCK_PLAYER] = Data1
		else
			table.insert(List, Data1)
		end
		local Data2 = {
			layoutOrder = 60,
			isBuilderIcon = true,
			id = ConstantsService.PERSON_BUTTONS.ADD_FRIEND,
			text = if IsUseDeviceOrientationResultMatch then nil else UseMemoResult4,
			onIcon = if IsUseDeviceOrientationResultMatch then ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.ICON.ADD_FRIEND_NEW else nil,
			offIcon = if IsUseDeviceOrientationResultMatch then ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.ICON.FRIEND_NEW else nil,
			buttonState = UseMemoResult3,
			buttonVariant = if IsUseDeviceOrientationResultMatch then nil else UseMemoResult5,
			shouldShow = function()
				-- upvalues: UseSignalStateResult1 (upval)
				return UseSignalStateResult1
			end,
			onActivated = function(p1)
				-- upvalues: PeopleAnalyticsManagerService (upval), GetFFlagAddPeoplePageCardLayoutFunction (upval), FriendStatusStoreService (upval), UseMemoResult1 (upval)
				PeopleAnalyticsManagerService:trackRequestFriendship(if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else nil)
				FriendStatusStoreService.sendFriendRequest(UseMemoResult1)
			end,
			isDisabled = FriendStatusStoreService.getIsFriendButtonDisabled(UserId),
			isGrayedOut = FriendStatusStoreService.getIsFriendButtonGrayedOut(UserId)
		}
		
		if GetFFlagAddPeoplePageCardLayoutFunction() then
			List[ConstantsService.PERSON_BUTTONS.ADD_FRIEND] = Data2
		else
			table.insert(List, Data2)
		end
		local Data3 = {
			isBuilderIcon = true,
			id = ConstantsService.PERSON_BUTTONS.REPORT_PLAYER,
			onIcon = if FFlagStandardizeSafetyIcon then ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.ICON.REPORT_PLAYER_FLAG else ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.ICON.REPORT_PLAYER_NEW,
			shouldShow = function()
				-- upvalues: UseMemoResult6 (upval)
				return UseMemoResult6
			end,
			onActivated = function(p1)
				-- upvalues: UseMemoResult1 (upval), PeopleReportAbuseMenuService (upval), GetFFlagAddPeoplePageCardLayoutFunction (upval)
				if UseMemoResult1 then
					PeopleReportAbuseMenuService:ReportPlayer(UseMemoResult1, if GetFFlagAddPeoplePageCardLayoutFunction() then p1 else "MenuPlayerList")
				end
			end,
			layoutOrder = if GetFFlagNewPeopleButtonOrderFunction() then 40 else 30
		}
		
		if GetFFlagAddPeoplePageCardLayoutFunction() then
			List[ConstantsService.PERSON_BUTTONS.REPORT_PLAYER] = Data3
		else
			table.insert(List, Data3)
		end
		local Data11 = {
			layoutOrder = 20,
			isBuilderIcon = true,
			id = ConstantsService.PERSON_BUTTONS.INSPECT,
			onIcon = ConstantsModule.PEOPLEPAGE.PERSON_BUTTONS.ICON.INSPECT_NEW,
			shouldShow = function()
				-- upvalues: GuiService (upval)
				return GuiService:GetInspectMenuEnabled()
			end,
			onActivated = function(p1)
				-- upvalues: UseMemoResult1 (upval), GetFFlagAddPeoplePageCardLayoutFunction (upval), PeopleAnalyticsManagerService (upval), UseMemoResult2 (upval), GuiService (upval), SettingsHubService (upval)
				if UseMemoResult1 then
					if GetFFlagAddPeoplePageCardLayoutFunction() then
						PeopleAnalyticsManagerService:trackInspectButton(game.GameId, UseMemoResult2, p1)
					else
						PeopleAnalyticsManagerService:trackInspectButton(game.GameId, UseMemoResult2)
					end
					GuiService:InspectPlayerFromUserIdWithCtx(UseMemoResult1.UserId, "escapeMenu")
					local HubRefResult = SettingsHubService.hubRef()
					
					if HubRefResult then
						HubRefResult:SetVisibility(false)
					end
				end
			end
		}
		
		if GetFFlagAddPeoplePageCardLayoutFunction() then
			List[ConstantsService.PERSON_BUTTONS.INSPECT] = Data11
			
			return List
		else
			table.insert(List, Data11)
			
			return List
		end
	end, {
		UseSignalStateResult, UseSignalStateResult1, UseMemoResult6,
		UseSignalStateResult2, IsUseDeviceOrientationResultMatch, UseMemoResult4,
		UseMemoResult5, UseMemoResult3
	}))
end