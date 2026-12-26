-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.0ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ReactModule = require(CorePackages.Packages.React)
local SignalsModule = require(CorePackages.Packages.Signals)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local FoundationModule = require(CorePackages.Packages.Foundation)
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceIndicatorFuncModule = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicatorFunc)
local ShowVoiceRestrictionEndedSnackbarModule = require(RobloxGui.Modules.VoiceChat.Helpers.showVoiceRestrictionEndedSnackbar)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlagsModule.FFlagKeepSideSheetOpenBesideMenu
local FFlagProactiveVoiceRestrictionsUFR = SharedFlagsModule.FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR = SharedFlagsModule.FFlagReactiveVoiceRestrictionsUFR
local FFlagMicIndicatorRequiresVoiceDevice = SharedFlagsModule.FFlagMicIndicatorRequiresVoiceDevice
local VoiceAnalyticsModule = require(RobloxGui.Modules.Settings.Analytics.VoiceAnalytics)
local GetFFlagEnableVoiceMuteAnalyticsModule = require(RobloxGui.Modules.Flags.GetFFlagEnableVoiceMuteAnalytics)
local EnableChromeAudioFocusManagement = game:DefineFastFlag("EnableChromeAudioFocusManagement", false)
local EnableChromeAudioFocusManagement1 = game:GetEngineFeature("AudioFocusManagement") and EnableChromeAudioFocusManagement
local MicConsumerRegistry = game:DefineFastFlag("MicConsumerRegistry", false)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local ServiceModule = require(Chrome.Service)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local IsVoiceChatSupportedModule = require(Chrome.Integrations.isVoiceChatSupported)
local RedVoiceDotModule = require(Chrome.Integrations.RedVoiceDot)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local UseIsPlaytestModeModule = require(Chrome.ChromeShared.Hooks.useIsPlaytestMode)
local FFlagEnablePlaytestModeUnibar = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnablePlaytestModeUnibar
local MappedSignal = ChromeUtilsModule.MappedSignal
local NewResult = if FFlagProactiveVoiceRestrictionsUFR then ChromeUtilsModule.ObservableValue.new(false) else MappedSignal.new(Default.muteChanged.Event, function(): boolean
	-- upvalues: Default (copy)
	return Default.localMuted == false
end)
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local NewResult1 = require(RobloxGui.Modules.SelfView.Analytics).new()
local ChromeIntegrationsToggleMic = if GetFFlagEnableVoiceMuteAnalyticsModule() then VoiceAnalyticsModule.new(RbxAnalyticsService, "Chrome.Integrations.ToggleMic") else nil
local RegisterResult = nil

local function handleRestrictedActivation(): boolean --[[ Line: 64 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Default (copy), FFlagReactiveVoiceRestrictionsUFR (copy), ShowVoiceRestrictionEndedSnackbarModule (copy)
	local VoiceRestrictionState = Default:GetVoiceRestrictionState(false)
	
	if VoiceRestrictionState == "restricted" then
		Default:ShowVoiceRestriction()
	elseif FFlagReactiveVoiceRestrictionsUFR and VoiceRestrictionState == "hiddenUntilRejoin" then
		ShowVoiceRestrictionEndedSnackbarModule()
	end
	return VoiceRestrictionState ~= "normal"
end

local function Activated(_)
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), FFlagReactiveVoiceRestrictionsUFR (copy), ShowVoiceRestrictionEndedSnackbarModule (copy), MicConsumerRegistry (copy), NewResult1 (copy), ChromeIntegrationsToggleMic (ref), handleRestrictedActivation (copy)
	if FFlagProactiveVoiceRestrictionsUFR then
		if handleRestrictedActivation() then return end
	end
	if MicConsumerRegistry then
		local MicManager = Default:GetMicManager()
		
		if MicManager and not MicManager:HasConsumer("voice_chat") and MicManager:GetConsumerCount() > 0 then
			MicManager:SetMicActiveForAllConsumers(MicManager.localMuted ~= false, "ChromeIntegrationsToggleMic")
			NewResult1:setLastCtx("SelfView")
			
			return
		end
	end
	Default:ToggleMic("ChromeIntegrationsToggleMic")
	NewResult1:setLastCtx("SelfView")
	
	if ChromeIntegrationsToggleMic then
		ChromeIntegrationsToggleMic:onToggleMuteSelf(not Default.localMuted)
	end
end

local function Activated1(_)
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), FFlagReactiveVoiceRestrictionsUFR (copy), ShowVoiceRestrictionEndedSnackbarModule (copy), handleRestrictedActivation (copy)
	if FFlagProactiveVoiceRestrictionsUFR then
		if handleRestrictedActivation() then return end
	end
	Default:RejoinPreviousChannel()
end

local function Activated2(_)
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), FFlagReactiveVoiceRestrictionsUFR (copy), ShowVoiceRestrictionEndedSnackbarModule (copy), handleRestrictedActivation (copy)
	if FFlagProactiveVoiceRestrictionsUFR then
		if handleRestrictedActivation() then return end
	end
	Default:ShowVoiceChatLoadingMessage()
end

local FFlagHideMicWhileJoinVoiceShown = SharedFlagsModule.FFlagHideMicWhileJoinVoiceShown
RegisterResult = ServiceModule:register({
	id = "toggle_mic_mute",
	label = "CoreScripts.TopBar.Mic",
	sideSheetPlacement = SideSheetPlacement.Unibar,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = Activated,
	isActivated = NewResult,
	components = {
		Icon = function(_)
			-- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule (copy), FFlagEnablePlaytestModeUnibar (copy), UseIsPlaytestModeModule (copy), MicConsumerRegistry (copy), Default (copy), ReactModule (copy), FFlagProactiveVoiceRestrictionsUFR (copy), SignalsReactModule (copy), FoundationModule (copy), FFlagReactiveVoiceRestrictionsUFR (copy), VoiceIndicatorFuncModule (copy), Players (copy), RedVoiceDotModule (copy)
			local IconSize = if FFlagTokenizeUnibarConstantsWithStyleProvider then UnibarStyle.use().ICON_SIZE else ConstantsModule.ICON_SIZE
			local UseIsPlaytestModeModuleResult = if FFlagEnablePlaytestModeUnibar then UseIsPlaytestModeModule() else nil
			local MicDark: string = if FFlagEnablePlaytestModeUnibar and UseIsPlaytestModeModuleResult then "MicDark" else "MicLight"
			local ImageLabel = nil
			
			if MicConsumerRegistry then
				local MicManager = Default:GetMicManager()
				local IsConsumerCountAbove: boolean = not (MicManager and MicManager:HasConsumer("voice_chat")) and (MicManager and MicManager:GetConsumerCount() > 0)
				local UseStateResult, UseStateResult2 = ReactModule.useState((if MicManager then MicManager.localMuted else nil) ~= false)
				local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
				local _, UseStateResult2_1 = ReactModule.useState(0)
				ReactModule.useEffect(function()
					-- upvalues: MicManager (copy), UseStateResult2 (copy), UseBindingResult2 (copy), UseStateResult2_1 (copy)
					if not MicManager then return end
					local EventConnection = MicManager.muteChanged.Event:Connect(function(Enabled)
						-- upvalues: UseStateResult2 (upval)
						UseStateResult2(Enabled ~= false)
					end)
					local EventConnection1 = MicManager.levelChanged.Event:Connect(function(p1)
						-- upvalues: UseBindingResult2 (upval)
						UseBindingResult2(p1)
					end)
					local EventConnection2 = MicManager.hasConsumersChanged.Event:Connect(function()
						-- upvalues: UseStateResult2_1 (upval)
						UseStateResult2_1(function(A: number): number
							return A + 1
						end)
					end)
					
					return function()
						-- upvalues: EventConnection (copy), EventConnection1 (copy), EventConnection2 (copy)
						EventConnection:Disconnect()
						EventConnection1:Disconnect()
						EventConnection2:Disconnect()
					end
				end, { MicManager })
				local Muted: string = if UseStateResult then "Muted" else "Unmuted"
				local MapResult = UseBindingResult:map(function(p1)
					-- upvalues: Default (upval), Muted (copy), MicDark (copy)
					return Default:GetIcon(Muted .. tostring(p1), MicDark)
				end)
				
				if IsConsumerCountAbove then
					ImageLabel = ReactModule.createElement("ImageLabel", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Size = UDim2.new(0, IconSize, 0, IconSize),
						Image = if UseStateResult then Default:GetIcon(Muted, MicDark) else MapResult
					})
				end
			end
			local UseSignalStateResult = if FFlagProactiveVoiceRestrictionsUFR then SignalsReactModule.useSignalState(function(p1)
				-- upvalues: Default (upval)
				return Default:GetVoiceRestrictionState(p1)
			end) else "normal"
			
			if FFlagProactiveVoiceRestrictionsUFR and UseSignalStateResult == "restricted" then
				return ReactModule.createElement(FoundationModule.Image, {
					Image = "icons/controls/microphoneMute",
					imageStyle = { Transparency = 0.5 },
					Size = UDim2.fromOffset(IconSize, IconSize)
				})
			elseif FFlagReactiveVoiceRestrictionsUFR and UseSignalStateResult == "hiddenUntilRejoin" then
				return ReactModule.createElement("ImageLabel", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(0, IconSize, 0, IconSize),
					Image = Default:GetIcon("Muted", MicDark)
				})
			elseif ImageLabel then
				return ImageLabel
			else
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, IconSize, 0, IconSize)
				}, {
					ReactModule.createElement(VoiceIndicatorFuncModule, {
						hideOnError = false,
						selectable = false,
						showConnectingShimmer = true,
						userId = tostring(Players.LocalPlayer.UserId),
						iconStyle = MicDark,
						size = UDim2.new(0, IconSize, 0, IconSize)
					}),
					(ReactModule.createElement(RedVoiceDotModule, { position = UDim2.new(1, -7, 1, -7) }))
				})
			end
		end
	}
})

local function updateMicActivated(VoiceRestrictionState) --[[ Line: 231 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: NewResult (copy), Default (copy)
	NewResult:set(VoiceRestrictionState == "normal" and Default.localMuted == false)
end

local function applyRestrictionState(): boolean --[[ Line: 235 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Default (copy), RegisterResult (ref), handleRestrictedActivation (copy), FFlagReactiveVoiceRestrictionsUFR (copy)
	if Default:GetVoiceRestrictionState(false) == "normal" then
		return false
	end
	RegisterResult.activated = handleRestrictedActivation
	
	if FFlagReactiveVoiceRestrictionsUFR then
		RegisterResult.availability:pinned()
	else
		RegisterResult.availability:unavailable()
	end
	return true
end

local function observeMicPresentation()
	-- upvalues: SignalsModule (copy), Default (copy), NewResult (copy), RegisterResult (ref), handleRestrictedActivation (copy), FFlagReactiveVoiceRestrictionsUFR (copy), updateMicActivated (copy)
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: Default (upval), NewResult (upval), RegisterResult (upval), handleRestrictedActivation (upval), FFlagReactiveVoiceRestrictionsUFR (upval), updateMicActivated (upval)
		updateMicActivated(Default:GetVoiceRestrictionState(p1))
		
		if Default:GetVoiceRestrictionState(false) == "normal" then return end
		RegisterResult.activated = handleRestrictedActivation
		
		if FFlagReactiveVoiceRestrictionsUFR then
			RegisterResult.availability:pinned()
		else
			RegisterResult.availability:unavailable()
		end
	end)
	local EventConnection = Default.muteChanged.Event:Connect(function()
		-- upvalues: Default (upval), NewResult (upval), updateMicActivated (upval)
		updateMicActivated(Default:GetVoiceRestrictionState(false))
	end)
	
	return function()
		-- upvalues: Effect (copy), EventConnection (copy)
		Effect()
		EventConnection:Disconnect()
	end
end

local function hasNonVoiceMicConsumer(): boolean --[[ Line: 269 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: Default (copy), MicConsumerRegistry (copy)
	local MicManager = Default:GetMicManager()
	
	return if MicConsumerRegistry and MicManager then (if MicManager:HasConsumer("voice_chat") then 1 else 0) < MicManager:GetConsumerCount() else false
end

local function pinVoiceMicWhenDeviceReady()
	-- upvalues: Default (copy), MicConsumerRegistry (copy), RegisterResult (ref), hasNonVoiceMicConsumer (copy)
	if not Default:HasLocalVoiceDevice() then
		if not hasNonVoiceMicConsumer() then
			RegisterResult.availability:unavailable()
			
			return
		end
	end
	RegisterResult.availability:pinned()
end

local function applyVoiceUIVisibility()
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), RegisterResult (ref), handleRestrictedActivation (copy), FFlagReactiveVoiceRestrictionsUFR (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), MicConsumerRegistry (copy), applyRestrictionState (copy), hasNonVoiceMicConsumer (copy)
	if FFlagProactiveVoiceRestrictionsUFR then
		local ApplyRestrictionStateResult: boolean = applyRestrictionState()
		if ApplyRestrictionStateResult then return end
	end
	if FFlagMicIndicatorRequiresVoiceDevice and Default.voiceUIVisible then
		if not Default:HasLocalVoiceDevice() then
			if not hasNonVoiceMicConsumer() then
				RegisterResult.availability:unavailable()
				
				return
			end
		end
		RegisterResult.availability:pinned()
	else
		if FFlagMicIndicatorRequiresVoiceDevice then
			if hasNonVoiceMicConsumer() then
				RegisterResult.availability:pinned()
				
				return
			end
		end
		if Default.voiceUIVisible then
			RegisterResult.availability:pinned()
		else
			RegisterResult.availability:unavailable()
		end
	end
end

local v1 = nil

local function isJoinVoiceShownWithoutVoiceChat(): boolean --[[ Line: 317 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Default (copy), v1 (ref), ServiceModule (copy)
	local MicManager = Default:GetMicManager()
	
	return v1 ~= nil and (MicManager ~= nil and (v1.availability:get() ~= ServiceModule.AvailabilitySignal.Unavailable and not MicManager:HasConsumer("voice_chat")))
end

local function updateMicAvailabilityFromConsumers()
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), RegisterResult (ref), handleRestrictedActivation (copy), FFlagReactiveVoiceRestrictionsUFR (copy), FFlagHideMicWhileJoinVoiceShown (copy), v1 (ref), ServiceModule (copy), applyRestrictionState (copy), isJoinVoiceShownWithoutVoiceChat (copy)
	if FFlagProactiveVoiceRestrictionsUFR then
		local ApplyRestrictionStateResult: boolean = applyRestrictionState()
		if ApplyRestrictionStateResult then return end
	end
	local MicManager = Default:GetMicManager()
	
	if FFlagHideMicWhileJoinVoiceShown then
		if isJoinVoiceShownWithoutVoiceChat() then
			RegisterResult.availability:unavailable()
			
			return
		end
	end
	if MicManager and MicManager:GetConsumerCount() > 0 then
		RegisterResult.availability:pinned()
		
		return
	end
	if not Default.voiceUIVisible then
		RegisterResult.availability:unavailable()
	end
end

local function updateMicIndicatorReady() --[[ Line: 347 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Default (copy), v1 (ref), ServiceModule (copy), isJoinVoiceShownWithoutVoiceChat (copy)
	local MicManager = Default:GetMicManager()
	
	if MicManager then
		local Enabled = false
		
		if MicManager:GetConsumerCount() > 0 then
			Enabled = not isJoinVoiceShownWithoutVoiceChat()
		end
		MicManager:SetMicIndicatorReady(Enabled)
	end
end

local function updateVoiceState(_, NewState)
	-- upvalues: FFlagProactiveVoiceRestrictionsUFR (copy), Default (copy), RegisterResult (ref), handleRestrictedActivation (copy), FFlagReactiveVoiceRestrictionsUFR (copy), EnableChromeAudioFocusManagement1 (copy), applyVoiceUIVisibility (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), MicConsumerRegistry (copy), updateMicAvailabilityFromConsumers (copy), Activated1 (copy), Activated2 (copy), Activated (copy), applyRestrictionState (copy), hasNonVoiceMicConsumer (copy)
	if FFlagProactiveVoiceRestrictionsUFR then
		local ApplyRestrictionStateResult: boolean = applyRestrictionState()
		if ApplyRestrictionStateResult then return end
	end
	if NewState ~= Enum.VoiceChatState.Ended then
		if EnableChromeAudioFocusManagement1 then
			applyVoiceUIVisibility()
		elseif FFlagMicIndicatorRequiresVoiceDevice then
			local Flag = false
			
			if Default:HasLocalVoiceDevice() then
				Flag = true
			elseif hasNonVoiceMicConsumer() then
				Flag = true
			else
				RegisterResult.availability:unavailable()
			end
			if Flag then
				RegisterResult.availability:pinned()
			end
		else
			RegisterResult.availability:pinned()
		end
	elseif MicConsumerRegistry then
		updateMicAvailabilityFromConsumers()
	else
		RegisterResult.availability:unavailable()
	end
	local IsNewStateMatch: boolean = NewState == Enum.VoiceChatState.Joining or NewState == Enum.VoiceChatState.JoiningRetry
	
	if NewState == Enum.VoiceChatState.Failed then
		RegisterResult.activated = Activated1
		
		return
	end
	if IsNewStateMatch then
		RegisterResult.activated = Activated2
	else
		RegisterResult.activated = Activated
	end
end

if IsVoiceChatSupportedModule() then
	if FFlagProactiveVoiceRestrictionsUFR then
		script.Destroying:Once((observeMicPresentation()))
	end
	Default:asyncInit():andThen(function()
		-- upvalues: Default (copy), updateVoiceState (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), EnableChromeAudioFocusManagement1 (copy), applyVoiceUIVisibility (copy), FFlagProactiveVoiceRestrictionsUFR (copy), RegisterResult (ref), handleRestrictedActivation (copy), FFlagReactiveVoiceRestrictionsUFR (copy), MicConsumerRegistry (copy), applyRestrictionState (copy), hasNonVoiceMicConsumer (copy)
		local Service = Default:getService()
		
		if Service then
			Service.StateChanged:Connect(updateVoiceState)
			Default:SetupParticipantListeners()
			
			if FFlagMicIndicatorRequiresVoiceDevice then
				Default:SubscribeToLocalAudioDeviceChanges(function()
					-- upvalues: updateVoiceState (upval), Service (copy)
					updateVoiceState(nil, Service.VoiceChatState)
				end)
			end
			if EnableChromeAudioFocusManagement1 then
				Default.showVoiceUI.Event:Connect(applyVoiceUIVisibility)
				Default.hideVoiceUI.Event:Connect(applyVoiceUIVisibility)
				applyVoiceUIVisibility()
				
				return
			end
			local Flag = false
			
			if FFlagProactiveVoiceRestrictionsUFR then
				local ApplyRestrictionStateResult: boolean = applyRestrictionState()
				if not ApplyRestrictionStateResult then
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				if FFlagMicIndicatorRequiresVoiceDevice then
					if not Default:HasLocalVoiceDevice() then
						if not hasNonVoiceMicConsumer() then
							RegisterResult.availability:unavailable()
							
							return
						end
					end
					RegisterResult.availability:pinned()
				else
					RegisterResult.availability:pinned()
				end
			end
		end
	end):catch(function() end)
end
if MicConsumerRegistry then
	local MicManager = Default:GetMicManager()
	
	if MicManager and MicManager.hasConsumersChanged then
		MicManager.hasConsumersChanged.Event:Connect(function()
			-- upvalues: updateMicAvailabilityFromConsumers (copy), FFlagHideMicWhileJoinVoiceShown (copy), Default (copy), v1 (ref), ServiceModule (copy), MicManager (copy), isJoinVoiceShownWithoutVoiceChat (copy)
			updateMicAvailabilityFromConsumers()
			
			if FFlagHideMicWhileJoinVoiceShown then
				local MicManager1 = Default:GetMicManager()
				
				if MicManager1 then
					local Enabled = false
					
					if MicManager1:GetConsumerCount() > 0 then
						Enabled = not isJoinVoiceShownWithoutVoiceChat()
					end
					MicManager1:SetMicIndicatorReady(Enabled)
				end
			else
				MicManager:SetMicIndicatorReady(MicManager:GetConsumerCount() > 0)
			end
		end)
		
		if FFlagHideMicWhileJoinVoiceShown then
			local JoinVoiceModule = require(Chrome.Integrations.JoinVoice)
			v1 = JoinVoiceModule
			JoinVoiceModule.availability:connect(function()
				-- upvalues: updateMicAvailabilityFromConsumers (copy), Default (copy), v1 (ref), ServiceModule (copy), isJoinVoiceShownWithoutVoiceChat (copy), updateMicIndicatorReady (copy)
				updateMicAvailabilityFromConsumers()
				updateMicIndicatorReady()
			end)
		end
		updateMicAvailabilityFromConsumers()
		
		if FFlagHideMicWhileJoinVoiceShown then
			updateMicIndicatorReady()
		else
			MicManager:SetMicIndicatorReady(MicManager:GetConsumerCount() > 0)
		end
	end
end
return RegisterResult