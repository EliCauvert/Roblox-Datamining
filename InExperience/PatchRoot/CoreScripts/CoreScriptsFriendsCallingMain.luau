local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(CorePackages.Packages.React)
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local FoundationModule = require(CorePackages.Packages.Foundation)
local CallPipModule = require(CorePackages.Workspace.Packages.FriendsCalling.CallPip)
local FFlagFriendsCallingCallEndedSnackbarModule = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingCallPipExclusiveThemesModule = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPipExclusiveThemes)
local FriendsCallingExternalContextModule = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingExternalContext)
local VoiceCallReceivedEventReceiverModule = require(CorePackages.Workspace.Packages.FriendsCalling.VoiceCallReceivedEventReceiver)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local FoundationProvider = FoundationModule.FoundationProvider
local FriendsCalling = Instance.new("Folder")
FriendsCalling.Name = "FriendsCalling"
FriendsCalling.Parent = CoreGui
local Host = {
	isInExperience = true,
	followsAppColorMode = false,
	displayOrder = require(CorePackages.Workspace.Packages.FriendsCalling.CallPipDisplayOrder).InExperience
}
local Element = nil

if require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPip) then
	local Default = require(CoreGui:WaitForChild("RobloxGui").Modules.VoiceChat.VoiceChatServiceManager).default
	local NewLocalization = if FFlagFriendsCallingCallEndedSnackbarModule then Localization.new(LocalizationService.RobloxLocaleId) else nil
	local OnOpenChat: ((any) -> ())? = nil
	
	if require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience() then
		local OpenConversationRequestSignalModule = require(CorePackages.Workspace.Packages.AppChat.openConversationRequestSignal)
		local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
		
		OnOpenChat = function(p1)
			-- upvalues: OpenConversationRequestSignalModule (copy), ChatEntryPointNames (copy)
			OpenConversationRequestSignalModule:fire(p1, ChatEntryPointNames.CallingPip)
		end
	end
	Element = ReactModule.createElement(function()
		-- upvalues: ReactModule (copy), Default (copy), OnOpenChat (ref), CallPipModule (copy), Host (copy), FFlagFriendsCallingCallPipExclusiveThemesModule (copy), FoundationProvider (copy), ColorMode (copy), FriendsCallingExternalContextModule (copy), FFlagFriendsCallingCallEndedSnackbarModule (copy), NewLocalization (copy), LocalizationProvider (copy)
		local UseResult = ReactModule.useCallback(function(p1)
			-- upvalues: Default (upval)
			local FriendsCallingUnmute = if p1 then "FriendsCallingUnmute" else nil
			local MicManager = Default:GetMicManager()
			
			if not MicManager or MicManager:HasConsumer("voice_chat") or MicManager:GetConsumerCount() <= 0 then
				if Default.service ~= nil and Default.localMuted == false then
					Default:ToggleMic(FriendsCallingUnmute)
				end
				if MicManager and MicManager.localMuted ~= nil and MicManager:GetConsumerCount() > 1 then
					MicManager:SetMicActiveForAllConsumers(false)
				end
				return
			elseif MicManager.localMuted == false then
				MicManager:SetMicActiveForAllConsumers(false, FriendsCallingUnmute)
			end
		end, {})
		local Element = ReactModule.createElement(CallPipModule, { host = Host })
		local Element1 = ReactModule.createElement(FriendsCallingExternalContextModule.Context.Provider, {
			value = ReactModule.useMemo(function()
				-- upvalues: UseResult (copy), OnOpenChat (upval)
				return {
					tryMuteExperienceVoice = UseResult,
					onOpenChat = OnOpenChat
				}
			end, { UseResult })
		}, {
			CallPip = if FFlagFriendsCallingCallPipExclusiveThemesModule then ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, { Content = Element }) else Element
		})
		
		return if FFlagFriendsCallingCallEndedSnackbarModule and NewLocalization then ReactModule.createElement(LocalizationProvider, { localization = NewLocalization }, { FriendsCalling = Element1 }) else Element1
	end)
end
ReactRobloxModule.createRoot(FriendsCalling):render(ReactModule.createElement(ReactModule.Fragment, nil, {
	CallPip = Element,
	VoiceCallReceivedEventReceiver = ReactModule.createElement(VoiceCallReceivedEventReceiverModule)
}))