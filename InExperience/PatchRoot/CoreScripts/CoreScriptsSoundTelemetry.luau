-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.4ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local SoundService = game:GetService("SoundService")
local Modules = game:GetService("CoreGui"):WaitForChild("RobloxGui"):WaitForChild("Modules")
local GetFFlagEnableSoundSessionTelemetryModule = require(Modules.Flags.GetFFlagEnableSoundSessionTelemetry)
local GetFIntSoundSessionTelemetryThrottleModule = require(Modules.Flags.GetFIntSoundSessionTelemetryThrottle)
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local LoggingProtocolModule = require(game:GetService("CorePackages").Workspace.Packages.LoggingProtocol)
local Default = LoggingProtocolModule.default
local AggregatedDataModule = require(Modules.AggregatedData)
local PlayingSoundsModule = require(Modules.PlayingSounds)
local Data = {
	eventName = "SoundSessionPlayback",
	description = " Aggregated session-end event of all music playback data ",
	links = "https://roblox.atlassian.net/wiki/spaces/MUS/pages/2065826132/Scaled+Analytics+Tech+Spec",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GetFIntSoundSessionTelemetryThrottleModule(),
	lastUpdated = { 23, 13, 6 }
}
local T = {}
local NewAggregatedData = AggregatedDataModule.new()
local NewPlayingSounds = PlayingSoundsModule.new(NewAggregatedData)

local function logSessionEvent()
	-- upvalues: NewAggregatedData (copy), RbxAnalyticsService (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), Default (copy), Data (copy)
	local List = {}
	local List1 = {}
	local List2 = {}
	
	for i, Value in pairs(NewAggregatedData) do
		table.insert(List, i)
		table.insert(List1, Value.loopcount)
		table.insert(List2, Value.playtime)
	end
	local Data1 = {
		asset_ids = table.concat(List, ","),
		loop_counts = table.concat(List1, ","),
		playback_seconds = table.concat(List2, ","),
		placeid = tostring(game.PlaceId),
		sessionid = RbxAnalyticsService:GetSessionId(),
		universeid = tostring(game.GameId)
	}
	
	if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		Data1.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	Default:logRobloxTelemetryEvent(Data, nil, Data1)
end

local function aggregateEndSessionData()
	-- upvalues: NewPlayingSounds (copy), logSessionEvent (copy)
	for i, Sound in pairs(NewPlayingSounds.sounds) do
		for i1, _ in pairs(Sound.instances) do
			NewPlayingSounds:removeSound(i, i1)
		end
	end
	logSessionEvent()
end

local function isAudible(Sound): boolean --[[ Line: 79 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: UserGameSettings (copy)
	return UserGameSettings.MasterVolume * (if Sound.SoundGroup then Sound.SoundGroup.Volume else 1) * Sound.Volume * Sound.RollOffGain > 0.01
end

local function onPlayed(Sound: Sound) --[[ Line: 91 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), UserGameSettings (copy), NewPlayingSounds (copy), isAudible (copy)
	if GetFFlagEnableSoundSessionTelemetryModule() and isAudible(Sound) then
		NewPlayingSounds:addSound(Sound.SoundId, Sound:GetDebugId(10))
	end
end

local function onPaused(Sound) --[[ Line: 97 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), NewPlayingSounds (copy)
	if GetFFlagEnableSoundSessionTelemetryModule() then
		NewPlayingSounds:removeSound(Sound.SoundId, Sound:GetDebugId(10))
	end
end

local function onStopped(Sound) --[[ Line: 103 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), NewPlayingSounds (copy)
	if GetFFlagEnableSoundSessionTelemetryModule() then
		NewPlayingSounds:removeSound(Sound.SoundId, Sound:GetDebugId(10))
	end
end

local function onEnded(Sound) --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), NewPlayingSounds (copy)
	if GetFFlagEnableSoundSessionTelemetryModule() then
		NewPlayingSounds:removeSound(Sound.SoundId, Sound:GetDebugId(10))
	end
end

local function onResumed(Sound: Sound) --[[ Line: 115 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), UserGameSettings (copy), NewPlayingSounds (copy), isAudible (copy)
	if GetFFlagEnableSoundSessionTelemetryModule() and isAudible(Sound) then
		NewPlayingSounds:addSound(Sound.SoundId, Sound:GetDebugId(10))
	end
end

local function onLooped(Sound, _) --[[ Line: 121 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), NewPlayingSounds (copy)
	if GetFFlagEnableSoundSessionTelemetryModule() then
		NewPlayingSounds:loopSound(Sound.SoundId, Sound:GetDebugId(10))
	end
end

local function unhookSoundEvents(Sound)
	-- upvalues: T (copy), GetFFlagEnableSoundSessionTelemetryModule (copy), NewPlayingSounds (copy)
	local Entry = T[Sound]
	
	if Entry ~= nil then
		for _, Connection in Entry do
			Connection:Disconnect()
		end
	end
	if GetFFlagEnableSoundSessionTelemetryModule() then
		NewPlayingSounds:removeSound(Sound.SoundId, Sound:GetDebugId(10))
	end
	T[Sound] = nil
end

local function hookupSoundEvents(Sound: Sound)
	-- upvalues: GetFFlagEnableSoundSessionTelemetryModule (copy), UserGameSettings (copy), NewPlayingSounds (copy), unhookSoundEvents (copy), T (copy), isAudible (copy), onPlayed (copy), onPaused (copy), onStopped (copy), onEnded (copy), onResumed (copy), onLooped (copy)
	if Sound.Playing and GetFFlagEnableSoundSessionTelemetryModule() and isAudible(Sound) then
		NewPlayingSounds:addSound(Sound.SoundId, Sound:GetDebugId(10))
	end
	T[Sound] = {
		Sound.Played:Connect(function()
			-- upvalues: Sound (copy), GetFFlagEnableSoundSessionTelemetryModule (upval), UserGameSettings (upval), NewPlayingSounds (upval), isAudible (upval), onPlayed (upval)
			if Sound.TimeLength == 0 or not Sound.IsLoaded then
				local Connection = nil
				Connection = Sound.Loaded:Connect(function()
					-- upvalues: Sound (upval), GetFFlagEnableSoundSessionTelemetryModule (upval), UserGameSettings (upval), NewPlayingSounds (upval), Connection (ref), isAudible (upval), onPlayed (upval)
					onPlayed(Sound)
					Connection:Disconnect()
				end)
				
				return
			end
			local Sound1 = Sound
			onPlayed(Sound1)
		end),
		Sound.Paused:Connect(function()
			-- upvalues: Sound (copy), GetFFlagEnableSoundSessionTelemetryModule (upval), NewPlayingSounds (upval), onPaused (upval)
			onPaused(Sound)
		end),
		Sound.Stopped:Connect(function()
			-- upvalues: Sound (copy), GetFFlagEnableSoundSessionTelemetryModule (upval), NewPlayingSounds (upval), onStopped (upval)
			onStopped(Sound)
		end),
		Sound.Ended:Connect(function()
			-- upvalues: Sound (copy), GetFFlagEnableSoundSessionTelemetryModule (upval), NewPlayingSounds (upval), onEnded (upval)
			onEnded(Sound)
		end),
		Sound.Resumed:Connect(function()
			-- upvalues: Sound (copy), GetFFlagEnableSoundSessionTelemetryModule (upval), UserGameSettings (upval), NewPlayingSounds (upval), isAudible (upval), onResumed (upval)
			onResumed(Sound)
		end),
		Sound.DidLoop:Connect(function(_, _)
			-- upvalues: Sound (copy), GetFFlagEnableSoundSessionTelemetryModule (upval), NewPlayingSounds (upval), onLooped (upval)
			onLooped(Sound)
		end),
		(Sound.AncestryChanged:Connect(function(Child, _)
			-- upvalues: unhookSoundEvents (upval), Sound (copy)
			if Child:FindFirstAncestorOfClass("DataModel") == nil then
				unhookSoundEvents(Sound)
			end
		end))
	}
end

if GetFFlagEnableSoundSessionTelemetryModule() then
	if game:GetEngineFeature("AudioInstanceAddedApiEnabled") then
		SoundService.AudioInstanceAdded:Connect(function(Sound: Sound)
			-- upvalues: T (copy), hookupSoundEvents (copy)
			if Sound:IsA("Sound") and not T[Sound] then
				hookupSoundEvents(Sound)
			end
		end)
	end
	game.Close:Connect(function()
		-- upvalues: aggregateEndSessionData (copy)
		aggregateEndSessionData()
	end)
end