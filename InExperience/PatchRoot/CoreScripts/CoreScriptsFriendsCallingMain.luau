local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(CorePackages.Packages.React)
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local FoundationModule = require(CorePackages.Packages.Foundation)
local CallPipModule = require(CorePackages.Workspace.Packages.FriendsCalling.CallPip)
local CallPipDisplayOrderModule = require(CorePackages.Workspace.Packages.FriendsCalling.CallPipDisplayOrder)
local FFlagFriendsCallingCallEndedSnackbarModule = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingCallPipExclusiveThemesModule = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPipExclusiveThemes)
local FFlagFriendsCallingCallReportModule = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallReport)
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
	displayOrder = CallPipDisplayOrderModule.InExperience
}
local Element = nil

if require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPip) then
	local Default = require(CoreGui:WaitForChild("RobloxGui").Modules.VoiceChat.VoiceChatServiceManager).default
	local NewLocalization = if FFlagFriendsCallingCallEndedSnackbarModule or FFlagFriendsCallingCallReportModule then Localization.new(LocalizationService.RobloxLocaleId) else nil
	local OnOpenChat: ((any) -> ())? = nil
	
	if require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience() then
		local OpenConversationRequestSignalModule = require(CorePackages.Workspace.Packages.AppChat.openConversationRequestSignal)
		local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
		
		OnOpenChat = function(p1)
			-- upvalues: OpenConversationRequestSignalModule (copy), ChatEntryPointNames (copy)
			OpenConversationRequestSignalModule:fire(p1, ChatEntryPointNames.CallingPip)
		end
	end
	local FFlagAbuseReportAttributes = false
	local v1: ((any) -> any)? = nil
	
	if FFlagFriendsCallingCallReportModule then
		FFlagAbuseReportAttributes = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAbuseReportAttributes
		local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
		local DynamicReportContainerModule = require(CorePackages.Workspace.Packages.GenericAbuseReporting.DynamicReportContainer)
		local AbuseVectorModule = require(CorePackages.Workspace.Packages.GenericAbuseReporting.AbuseVector)
		local FocusNavigationUtilsModule = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
		local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
		local FocusRoot = FocusNavigationUtilsModule.FocusRoot
		local RoactNavigationModule = require(CorePackages.Packages.RoactNavigation)
		local RoactServices = require(CorePackages.Workspace.Packages.RoactServices).RoactServices
		local config = {
			isFocused = function(): boolean
				return true
			end,
			addListener = function(_, _)
				return { remove = function() end }
			end
		}
		local Services = {
			[require(CorePackages.Workspace.Packages.RoactServiceTags).RoactNetworking] = require(CorePackages.Workspace.Packages.Http).NetworkLayers.requestInternalWrapper((game:GetService("HttpService")))
		}
		local FrameProps = { Size = UDim2.fromScale(1, 1) }
		
		v1 = function(p1)
			-- upvalues: ReactModule (copy), CallPipDisplayOrderModule (copy), CoreScriptsRootProvider (copy), RoactNavigationModule (copy), config (copy), RoactServices (copy), Services (copy), FocusRoot (copy), FrameProps (copy), FocusNavigableSurfaceIdentifierEnum (copy), DynamicReportContainerModule (copy), AbuseVectorModule (copy)
			local Report = p1.report
			
			return ReactModule.createElement("ScreenGui", {
				IgnoreGuiInset = true,
				ResetOnSpawn = false,
				DisplayOrder = CallPipDisplayOrderModule.InExperience + 1,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			}, {
				Providers = ReactModule.createElement(CoreScriptsRootProvider, nil, {
					Navigation = ReactModule.createElement(RoactNavigationModule.Provider, { value = config }, {
						Services = ReactModule.createElement(RoactServices.ServiceProvider, { services = Services }, {
							FocusNavigationCoreScriptsWrapper = ReactModule.createElement(FocusRoot, {
								isIsolated = true,
								isAutoFocusRoot = true,
								frameProps = FrameProps,
								surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay
							}, {
								DynamicReport = ReactModule.createElement(DynamicReportContainerModule, {
									abuseVector = AbuseVectorModule.FriendsCall,
									attributes = ReactModule.useMemo(function()
										-- upvalues: Report (copy)
										return {
											targetId = Report.targetId,
											voiceChannelId = Report.voiceChannelId,
											openedAtMs = Report.openedAtMs
										}
									end, { Report }),
									analyticsTargetId = Report.targetId,
									onClose = p1.onClose
								})
							})
						})
					})
				})
			})
		end
	end
	local function renderPipElement(UseMemoResult)
		-- upvalues: ReactModule (copy), CallPipModule (copy), Host (copy), FFlagFriendsCallingCallPipExclusiveThemesModule (copy), FoundationProvider (copy), ColorMode (copy), FriendsCallingExternalContextModule (copy), FFlagFriendsCallingCallEndedSnackbarModule (copy), FFlagFriendsCallingCallReportModule (copy), NewLocalization (copy), LocalizationProvider (copy)
		local Element = ReactModule.createElement(CallPipModule, { host = Host })
		local Element1 = ReactModule.createElement(FriendsCallingExternalContextModule.Context.Provider, { value = UseMemoResult }, {
			CallPip = if FFlagFriendsCallingCallPipExclusiveThemesModule then ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, { Content = Element }) else Element
		})
		
		if (FFlagFriendsCallingCallEndedSnackbarModule or FFlagFriendsCallingCallReportModule) and NewLocalization then
			return (ReactModule.createElement(LocalizationProvider, { localization = NewLocalization }, { FriendsCalling = Element1 }))
		else
			return Element1
		end
	end
	
	Element = ReactModule.createElement(function()
		-- upvalues: FFlagFriendsCallingCallReportModule (copy), ReactModule (copy), Default (copy), OnOpenChat (ref), FFlagAbuseReportAttributes (ref), renderPipElement (copy), v1 (ref)
		local Report = nil
		local v2 = nil
		local UseResult = nil
		
		if FFlagFriendsCallingCallReportModule then
			local UseStateResult2
			Report, UseStateResult2 = ReactModule.useState(function()
				return nil
			end)
			v2 = UseStateResult2
			UseResult = ReactModule.useCallback(function()
				-- upvalues: UseStateResult2 (copy)
				UseStateResult2(nil)
			end, {})
		end
		local UseResult1 = ReactModule.useCallback(function(p1)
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
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UseResult1 (copy), OnOpenChat (upval), FFlagFriendsCallingCallReportModule (upval), FFlagAbuseReportAttributes (upval), v2 (ref)
			return {
				tryMuteExperienceVoice = UseResult1,
				onOpenChat = OnOpenChat,
				onOpenCallReport = if FFlagFriendsCallingCallReportModule and FFlagAbuseReportAttributes then v2 else nil
			}
		end, { UseResult1, v2 })
		
		return if FFlagFriendsCallingCallReportModule then ReactModule.createElement(ReactModule.Fragment, nil, {
			CallPip = ReactModule.useMemo(function()
				-- upvalues: renderPipElement (upval), UseMemoResult (copy)
				return (renderPipElement(UseMemoResult))
			end, { UseMemoResult }),
			CallReport = if Report == nil or UseResult == nil or v1 == nil then nil else ReactModule.createElement(v1, { report = Report, onClose = UseResult })
		}) else renderPipElement(UseMemoResult)
	end)
end
ReactRobloxModule.createRoot(FriendsCalling):render(ReactModule.createElement(ReactModule.Fragment, nil, {
	CallPip = Element,
	VoiceCallReceivedEventReceiver = ReactModule.createElement(VoiceCallReceivedEventReceiverModule)
}))