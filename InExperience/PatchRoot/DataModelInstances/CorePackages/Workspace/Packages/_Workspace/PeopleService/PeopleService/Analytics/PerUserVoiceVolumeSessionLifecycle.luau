-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Players = game:GetService("Players")
local VoiceChatService = game:GetService("VoiceChatService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CoreGui = game:GetService("CoreGui")
local PeopleService = script:FindFirstAncestor("PeopleService")
local Parent = PeopleService.Parent
local FlagsModule = require(PeopleService.Flags)
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = FlagsModule.FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local FFlagVoiceVolumeControlsPerUserPlayerListButton = FlagsModule.FFlagVoiceVolumeControlsPerUserPlayerListButton
local FFlagVoiceVolumeControlsPerUserPlayerGridMenu = FlagsModule.FFlagVoiceVolumeControlsPerUserPlayerGridMenu
local VoiceVolumeControlsEligibility = require(Parent.VoiceChatCore).VoiceVolumeControlsEligibility
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local Flag = false
local Flag1 = false
local IsVoiceChatVolumeSliderVisible = false
local v1 = nil
local v2 = nil
local PlayerRemovingConnection = nil

local function getVoiceChatServiceManager() --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CoreGui (copy)
	return require(CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules"):WaitForChild("VoiceChat"):WaitForChild("VoiceChatServiceManager")).default
end

local function getPlaySessionId()
	-- upvalues: RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy)
	if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		return RbxAnalyticsService:GetPlaySessionId()
	else
		return nil
	end
end

local function getVoiceSessionId(p1)
	local SessionId = nil
	
	return if pcall(function()
		-- upvalues: SessionId (ref), p1 (copy)
		SessionId = p1:GetSessionId()
	end) and SessionId ~= nil and SessionId ~= "" then SessionId else nil
end

local function beginSession(p1)
	-- upvalues: Flag1 (ref), IsVoiceChatVolumeSliderVisible (ref), VoiceVolumeControlsEligibility (copy), VoiceChatService (copy), v1 (ref), PeopleService (copy)
	if Flag1 then return end
	Flag1 = true
	IsVoiceChatVolumeSliderVisible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
	local SessionId = nil
	v1 = if pcall(function()
		-- upvalues: SessionId (ref), p1 (copy)
		SessionId = p1:GetSessionId()
	end) and SessionId ~= nil and SessionId ~= "" then SessionId else nil
	
	if IsVoiceChatVolumeSliderVisible then
		require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
	end
end

local function flushSession()
	-- upvalues: Flag1 (ref), IsVoiceChatVolumeSliderVisible (ref), v1 (ref), PeopleService (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy)
	if not Flag1 then return end
	Flag1 = false
	
	if IsVoiceChatVolumeSliderVisible then
		require(PeopleService.Analytics.PeopleAnalyticsManager):flushPerUserVoiceVolumeSession(if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then RbxAnalyticsService:GetPlaySessionId() else nil, v1)
		IsVoiceChatVolumeSliderVisible = false
		v1 = nil
	else
		IsVoiceChatVolumeSliderVisible = false
		v1 = nil
	end
end

local function tryBeginIfJoined(p1)
	-- upvalues: Flag1 (ref), IsVoiceChatVolumeSliderVisible (ref), VoiceVolumeControlsEligibility (copy), VoiceChatService (copy), v1 (ref), PeopleService (copy)
	local Service = p1:getService()
	
	if (Service and Service.VoiceChatState) == Enum.VoiceChatState.Joined then
		if Flag1 then return end
		Flag1 = true
		IsVoiceChatVolumeSliderVisible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
		local SessionId = nil
		v1 = if pcall(function()
			-- upvalues: SessionId (ref), p1 (copy)
			SessionId = p1:GetSessionId()
		end) and SessionId ~= nil and SessionId ~= "" then SessionId else nil
		
		if IsVoiceChatVolumeSliderVisible then
			require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
		end
	end
end

return {
	ensureStarted = function()
		-- upvalues: Flag (ref), FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (copy), FFlagVoiceVolumeControlsPerUserPlayerListButton (copy), FFlagVoiceVolumeControlsPerUserPlayerGridMenu (copy), CoreGui (copy), Players (copy), PlayerRemovingConnection (ref), Flag1 (ref), IsVoiceChatVolumeSliderVisible (ref), v1 (ref), PeopleService (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy), v2 (ref), VoiceVolumeControlsEligibility (copy), VoiceChatService (copy), getVoiceChatServiceManager (copy)
		if Flag then return end
		if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then return end
		if not FFlagVoiceVolumeControlsPerUserPlayerListButton and not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then return end
		if game:GetEngineFeature("VoiceChatSupported") then
			Flag = true
			task.defer(function()
				-- upvalues: CoreGui (upval), Players (upval), PlayerRemovingConnection (upval), Flag1 (upval), IsVoiceChatVolumeSliderVisible (upval), v1 (upval), PeopleService (upval), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (upval), RbxAnalyticsService (upval), v2 (upval), VoiceVolumeControlsEligibility (upval), VoiceChatService (upval), getVoiceChatServiceManager (upval)
				local VoiceChatServiceManager = getVoiceChatServiceManager()
				local LocalPlayer = Players.LocalPlayer
				
				if LocalPlayer then
					PlayerRemovingConnection = Players.PlayerRemoving:Connect(function(Player)
						-- upvalues: LocalPlayer (copy), Flag1 (upval), IsVoiceChatVolumeSliderVisible (upval), v1 (upval), PeopleService (upval), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (upval), RbxAnalyticsService (upval)
						if Player ~= LocalPlayer then return end
						if not Flag1 then return end
						Flag1 = false
						
						if IsVoiceChatVolumeSliderVisible then
							require(PeopleService.Analytics.PeopleAnalyticsManager):flushPerUserVoiceVolumeSession(if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then RbxAnalyticsService:GetPlaySessionId() else nil, v1)
							IsVoiceChatVolumeSliderVisible = false
							v1 = nil
						else
							IsVoiceChatVolumeSliderVisible = false
							v1 = nil
						end
					end)
				end
				VoiceChatServiceManager:asyncInit():andThen(function()
					-- upvalues: v2 (upval), VoiceChatServiceManager (copy), Flag1 (upval), IsVoiceChatVolumeSliderVisible (upval), VoiceVolumeControlsEligibility (upval), VoiceChatService (upval), v1 (upval), PeopleService (upval), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (upval), RbxAnalyticsService (upval)
					v2 = function(_, VoiceChatState)
						-- upvalues: VoiceChatServiceManager (upval), Flag1 (upval), IsVoiceChatVolumeSliderVisible (upval), VoiceVolumeControlsEligibility (upval), VoiceChatService (upval), v1 (upval), PeopleService (upval), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (upval), RbxAnalyticsService (upval)
						if VoiceChatState == Enum.VoiceChatState.Joined then
							if Flag1 then return end
							Flag1 = true
							IsVoiceChatVolumeSliderVisible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
							local SessionId = nil
							v1 = if pcall(function()
								-- upvalues: SessionId (ref), VoiceChatServiceManager (copy)
								SessionId = VoiceChatServiceManager:GetSessionId()
							end) and SessionId ~= nil and SessionId ~= "" then SessionId else nil
							
							if IsVoiceChatVolumeSliderVisible then
								require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
							end
						elseif VoiceChatState == Enum.VoiceChatState.Ended or VoiceChatState == Enum.VoiceChatState.Failed then
							if not Flag1 then return end
							Flag1 = false
							
							if not IsVoiceChatVolumeSliderVisible then
								IsVoiceChatVolumeSliderVisible = false
								v1 = nil
								
								return
							end
							require(PeopleService.Analytics.PeopleAnalyticsManager):flushPerUserVoiceVolumeSession(if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then RbxAnalyticsService:GetPlaySessionId() else nil, v1)
							IsVoiceChatVolumeSliderVisible = false
							v1 = nil
						end
					end
					
					VoiceChatServiceManager:subscribe("OnStateChanged", v2)
					local Service = VoiceChatServiceManager:getService()
					
					if (Service and Service.VoiceChatState) == Enum.VoiceChatState.Joined then
						if Flag1 then return end
						Flag1 = true
						IsVoiceChatVolumeSliderVisible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
						local SessionId = nil
						v1 = if pcall(function()
							-- upvalues: SessionId (ref), VoiceChatServiceManager (copy)
							SessionId = VoiceChatServiceManager:GetSessionId()
						end) and SessionId ~= nil and SessionId ~= "" then SessionId else nil
						
						if IsVoiceChatVolumeSliderVisible then
							require(PeopleService.Analytics.PeopleAnalyticsManager):resetPerUserVoiceVolumeSession()
						end
					end
				end):catch(function() end)
			end)
		end
	end
}