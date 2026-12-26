-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local SignalsModule = require(CorePackages.Packages.Signals)
local FoundationModule = require(CorePackages.Packages.Foundation)
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local ConstantsModule = require(RobloxGui.Modules.VoiceChat.Constants)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local CommonFtuxTooltipModule = require(Chrome.Integrations.CommonFtuxTooltip)
local ConstantsModule1 = require(Chrome.ChromeShared.Unibar.Constants)
local IsVoiceChatSupportedModule = require(Chrome.Integrations.isVoiceChatSupported)
local VoiceJoinProgress = ConstantsModule.VOICE_JOIN_PROGRESS
local PromptTypeModule = require(RobloxGui.Modules.VoiceChatPrompt.PromptType)
local ObserveCurrentContextIdFunction: (any) -> () = require(CorePackages.Workspace.Packages.CrossExperience).Utils.observeCurrentContextId
local GetIconFunction = require(CorePackages.Workspace.Packages.VoiceChat).Utils.GetIcon
local ContextId = require(CorePackages.Workspace.Packages.CrossExperience).Constants.AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID
local GetFFlagIntegratePhoneUpsellJoinVoiceFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIntegratePhoneUpsellJoinVoice
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local FFlagProactiveVoiceRestrictionsUFR = require(CorePackages.Workspace.Packages.SharedFlags).FFlagProactiveVoiceRestrictionsUFR
local FFlagAgeCheckJoinIntentUnmutes = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local CheckShouldShowJoinVoiceInEvent = game:DefineFastFlag("CheckShouldShowJoinVoiceInEvent", false)
local ReplaceJoinVoiceIconToMuted = game:DefineFastFlag("ReplaceJoinVoiceIconToMuted", false)
local JoinVoiceFtuxShowDelayMs = game:DefineFastInt("JoinVoiceFtuxShowDelayMs", 1000)
local JoinVoiceFtuxDismissDelayMs = game:DefineFastInt("JoinVoiceFtuxDismissDelayMs", 5000)
local UnibarJoinVoiceTooltipPriority = game:DefineFastInt("UnibarJoinVoiceTooltipPriority", 1000)
local EnableChromeJoinVoiceTooltip = game:DefineFastFlag("EnableChromeJoinVoiceTooltip", false)
local ServiceModule = require(Chrome.Service)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local Enabled = false
local Flag = false
local Unavailable = ServiceModule.AvailabilitySignal.Unavailable

function getShouldShowJoinVoiceTooltip()
	-- upvalues: Default (copy), Flag (ref)
	local AgeVerificationOverlay = Default:FetchAgeVerificationOverlay()
	local ShowJoinVoiceUpsellTooltip = not Flag and (AgeVerificationOverlay and AgeVerificationOverlay.showJoinVoiceUpsellTooltip)
	Flag = true
	
	return ShowJoinVoiceUpsellTooltip
end

local RegisterResult = nil
RegisterResult = ServiceModule:register({
	id = "join_voice",
	label = "CoreScripts.TopBar.JoinVoice",
	initialAvailability = ServiceModule.AvailabilitySignal.Unavailable,
	sideSheetPlacement = SideSheetPlacement.Unibar,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = function()
		-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), GetFFlagIntegratePhoneUpsellJoinVoiceFunction (copy), RobloxGui (copy), ConstantsModule (copy)
		if not FFlagProactiveVoiceRestrictionsUFR or Default:GetVoiceRestrictionState(false) == "normal" then
			local SettingsHubModule = if GetFFlagIntegratePhoneUpsellJoinVoiceFunction() then require(RobloxGui.Modules.Settings.SettingsHub) else nil
			Default.pendingConnectionSource = ConstantsModule.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
			Default:JoinVoice(SettingsHubModule)
		end
	end,
	components = {
		Icon = function()
			-- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule1 (copy), ReplaceJoinVoiceIconToMuted (copy), GetIconFunction (copy), EnableChromeJoinVoiceTooltip (copy), ReactModule (copy), FoundationModule (copy), CommonIconModule (copy), CommonFtuxTooltipModule (copy), UnibarJoinVoiceTooltipPriority (copy), JoinVoiceFtuxShowDelayMs (copy), JoinVoiceFtuxDismissDelayMs (copy), Default (copy), ConstantsModule (copy)
			local IconSize = if FFlagTokenizeUnibarConstantsWithStyleProvider then UnibarStyle.use().ICON_SIZE else ConstantsModule1.ICON_SIZE
			local Muted = if ReplaceJoinVoiceIconToMuted then GetIconFunction("Muted", "MicLight") else "icons/controls/publicAudioJoin"
			
			if EnableChromeJoinVoiceTooltip then
				return ReactModule.createElement(FoundationModule.View, { Size = UDim2.new(0, IconSize, 0, IconSize) }, {
					Icon = CommonIconModule(Muted),
					Tooltip = CommonFtuxTooltipModule({
						id = "JOIN_VOICE",
						dismissOnOutsideInput = true,
						headerKey = "CoreScripts.FTUX.Heading.JoinVoice",
						bodyKey = "CoreScripts.FTUX.Label.JoinVoiceDescription",
						priority = UnibarJoinVoiceTooltipPriority,
						isIconVisible = getShouldShowJoinVoiceTooltip(),
						showDelay = JoinVoiceFtuxShowDelayMs,
						dismissDelay = JoinVoiceFtuxDismissDelayMs,
						onDismissed = function()
							-- upvalues: Default (upval), ConstantsModule (upval)
							pcall(function()
								-- upvalues: Default (upval), ConstantsModule (upval)
								Default:RecordUserSeenModal(ConstantsModule.MODAL_IDS.IN_EXP_JOIN_VOICE_UPSELL)
							end)
						end
					})
				})
			else
				return (CommonIconModule(Muted))
			end
		end
	}
})

if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() then
	return RegisterResult
end
local function setAvailability(Available)
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), RegisterResult (ref), Unavailable (ref), Enabled (ref), ServiceModule (copy)
	if FFlagProactiveVoiceRestrictionsUFR and Default:GetVoiceRestrictionState(false) ~= "normal" then
		RegisterResult.availability:unavailable()
		
		return
	end
	Unavailable = Available
	
	if not Enabled then
		if Available == ServiceModule.AvailabilitySignal.Available then
			RegisterResult.availability:available()
			
			return
		end
		if Available == ServiceModule.AvailabilitySignal.Unavailable then
			RegisterResult.availability:unavailable()
		end
	end
end

local function HideOrShowJoinVoiceButton(Joined)
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), RegisterResult (ref), VoiceJoinProgress (copy), CheckShouldShowJoinVoiceInEvent (copy), setAvailability (copy), ServiceModule (copy), ConstantsModule (copy), PromptTypeModule (copy)
	if FFlagProactiveVoiceRestrictionsUFR and Default:GetVoiceRestrictionState(false) ~= "normal" then
		RegisterResult.availability:unavailable()
		
		return
	end
	if Joined == VoiceJoinProgress.Suspended and (not CheckShouldShowJoinVoiceInEvent or Default:ShouldShowJoinVoice()) then
		setAvailability(ServiceModule.AvailabilitySignal.Available)
		
		return
	end
	if Joined == VoiceJoinProgress.Joined then
		setAvailability(ServiceModule.AvailabilitySignal.Unavailable)
		
		if Default.inExpUpsellEntrypoint == ConstantsModule.IN_EXP_UPSELL_ENTRYPOINTS.JOIN_VOICE then
			Default:ToggleMic()
			Default:showPrompt(PromptTypeModule.VoiceConsentAcceptedToast)
		end
	end
end

if FFlagProactiveVoiceRestrictionsUFR then
	script.Destroying:Once((SignalsModule.createEffect(function(p1)
		-- upvalues: Default (copy), RegisterResult (ref)
		if Default:GetVoiceRestrictionState(p1) ~= "normal" then
			RegisterResult.availability:unavailable()
		end
	end)))
end
ObserveCurrentContextIdFunction(function(ContextId1)
	-- upvalues: ContextId (copy), Enabled (ref), Unavailable (ref), RegisterResult (ref), setAvailability (copy)
	local IsContextIdMatch = ContextId1 == ContextId
	
	if Enabled ~= IsContextIdMatch then
		Enabled = IsContextIdMatch
		
		if Enabled then
			Unavailable = RegisterResult.availability:get()
			RegisterResult.availability:unavailable()
		else
			setAvailability(Unavailable)
		end
	end
end)

if FFlagAgeCheckJoinIntentUnmutes then
	Default.ageCheckEndedWithoutVoice.Event:Connect(function()
		-- upvalues: setAvailability (copy), ServiceModule (copy)
		setAvailability(ServiceModule.AvailabilitySignal.Unavailable)
	end)
end
if IsVoiceChatSupportedModule() then
	if GetFFlagIntegratePhoneUpsellJoinVoiceFunction() then
		task.spawn(function()
			-- upvalues: Default (copy), setAvailability (copy), ServiceModule (copy), HideOrShowJoinVoiceButton (copy)
			if Default:ShouldShowJoinVoice() then
				setAvailability(ServiceModule.AvailabilitySignal.Available)
			end
			Default.VoiceJoinProgressChanged.Event:Connect(HideOrShowJoinVoiceButton)
		end)
	else
		if Default:ShouldShowJoinVoice() then
			setAvailability(ServiceModule.AvailabilitySignal.Available)
		end
		Default.VoiceJoinProgressChanged.Event:Connect(HideOrShowJoinVoiceButton)
	end
end
return RegisterResult