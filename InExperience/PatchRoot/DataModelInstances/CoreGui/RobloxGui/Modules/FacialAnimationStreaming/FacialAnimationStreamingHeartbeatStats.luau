-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local MockableProxyServicesModule = require(CorePackages.Workspace.Packages.MockableProxyServices)
local FFlagFacialAnimationStreamingUseExtractedModulesModule = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingUseExtractedModules)
local Players = if FFlagFacialAnimationStreamingUseExtractedModulesModule then MockableProxyServicesModule.Players else game:GetService("Players")
local RbxAnalyticsService = if FFlagFacialAnimationStreamingUseExtractedModulesModule then MockableProxyServicesModule.RbxAnalyticsService else game:GetService("RbxAnalyticsService")
local FaceAnimatorService = if FFlagFacialAnimationStreamingUseExtractedModulesModule then MockableProxyServicesModule.FaceAnimatorService else game:GetService("FaceAnimatorService")
local GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule = require(RobloxGui.Modules.Flags.GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSec)
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local AvatarChatHeartbeatStatsModule = require(script.Parent.RobloxTelemetryConfigs.AvatarChatHeartbeatStats)
local Flag = false
local Config = { None = 0, AudioOnly = 1, VideoOnly = 2, AudioVideo = 3 }
local None = Config.None
local T = {}
local v1 = nil
local Connections = {}

local function updateTrackingTimes() --[[ Line: 52 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), T (copy), None (ref)
	local ClockTime = os.clock()
	
	if v1 then
		local None1 = None
		T[None1] += ClockTime - v1
	end
	v1 = ClockTime
end

local function reportHeartbeat()
	-- upvalues: RbxAnalyticsService (copy), Players (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), None (ref), v1 (ref), T (copy), Default (copy), AvatarChatHeartbeatStatsModule (copy), updateTrackingTimes (copy)
	local Data = {
		pid = tostring(game.PlaceId),
		sessionid = RbxAnalyticsService:GetSessionId(),
		userid = tostring(Players.LocalPlayer.UserId),
		universeid = tostring(game.GameId)
	}
	
	if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		Data.playSessionId = RbxAnalyticsService:GetPlaySessionId()
	end
	Data.trackingMode = None
	updateTrackingTimes()
	for i, Value in T do
		Data[tostring(i)] = Value
		T[i] = 0
	end
	Default:logRobloxTelemetryEvent(AvatarChatHeartbeatStatsModule, nil, Data)
end

local function startHeartbeat() --[[ Line: 87 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule (copy), Flag (ref), reportHeartbeat (copy)
	local FIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule: number = GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule()
	
	if FIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule > 0 and not Flag then
		Flag = true
		task.spawn(function()
			-- upvalues: Flag (upval), reportHeartbeat (upval), FIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule (copy)
			while Flag do
				reportHeartbeat()
				task.wait(FIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule)
			end
			Flag = false
		end)
	end
end

local function updateTrackingMode()
	-- upvalues: v1 (ref), T (copy), None (ref), FaceAnimatorService (copy), Config (copy), updateTrackingTimes (copy)
	updateTrackingTimes()
	if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then
		None = Config.AudioVideo
		
		return
	end
	if FaceAnimatorService.VideoAnimationEnabled then
		None = Config.VideoOnly
		
		return
	end
	if FaceAnimatorService.AudioAnimationEnabled then
		None = Config.AudioOnly
	else
		None = Config.None
	end
end

return {
	Initialize = function()
		-- upvalues: GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule (copy), Config (copy), T (copy), Connections (copy), FaceAnimatorService (copy), v1 (ref), None (ref), Flag (ref), reportHeartbeat (copy), updateTrackingTimes (copy), startHeartbeat (copy)
		if GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule() <= 0 then return end
		for _, Value in Config do
			T[Value] = 0
		end
		Connections.videoAnimationEnabled = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(function()
			-- upvalues: v1 (upval), T (upval), None (upval), FaceAnimatorService (upval), Config (upval), updateTrackingTimes (upval)
			updateTrackingTimes()
			if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then
				None = Config.AudioVideo
				
				return
			end
			if FaceAnimatorService.VideoAnimationEnabled then
				None = Config.VideoOnly
				
				return
			end
			if FaceAnimatorService.AudioAnimationEnabled then
				None = Config.AudioOnly
			else
				None = Config.None
			end
		end)
		Connections.audioAnimationEnabled = FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(function()
			-- upvalues: v1 (upval), T (upval), None (upval), FaceAnimatorService (upval), Config (upval), updateTrackingTimes (upval)
			updateTrackingTimes()
			if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then
				None = Config.AudioVideo
				
				return
			end
			if FaceAnimatorService.VideoAnimationEnabled then
				None = Config.VideoOnly
				
				return
			end
			if FaceAnimatorService.AudioAnimationEnabled then
				None = Config.AudioOnly
			else
				None = Config.None
			end
		end)
		updateTrackingTimes()
		None = if FaceAnimatorService.VideoAnimationEnabled and FaceAnimatorService.AudioAnimationEnabled then Config.AudioVideo elseif FaceAnimatorService.VideoAnimationEnabled then Config.VideoOnly elseif FaceAnimatorService.AudioAnimationEnabled then Config.AudioOnly else Config.None
		startHeartbeat()
	end,
	Cleanup = function()
		-- upvalues: GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule (copy), Connections (copy), Flag (ref)
		if GetFIntFacialAnimationStreamingHeartbeatStatsIntervalSecModule() <= 0 then return end
		for _, Connection in pairs(Connections) do
			if Connection then
				Connection:Disconnect()
			end
		end
		table.clear(Connections)
		Flag = false
	end
}