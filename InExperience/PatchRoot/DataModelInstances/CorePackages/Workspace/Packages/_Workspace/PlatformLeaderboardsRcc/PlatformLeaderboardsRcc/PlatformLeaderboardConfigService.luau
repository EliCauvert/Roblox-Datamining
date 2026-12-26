-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local AppCommonLibModule = require(Parent1.AppCommonLib)
local SharedFlagsModule = require(Parent1.SharedFlags)
local Signal = AppCommonLibModule.Signal
local _ = require(Parent.PlatformLeaderboardTypes)
local _ = require(Parent.PlatformLeaderboardFetcher)
local PlatformLeaderboardConfigPollIntervalSeconds = game:DefineFastInt("PlatformLeaderboardConfigPollIntervalSeconds", 300)
local PlatformLeaderboardConfigPollMaxJitterSeconds = game:DefineFastInt("PlatformLeaderboardConfigPollMaxJitterSeconds", 60)
local FFlagPlatformLeaderboardDebugLogging = SharedFlagsModule.FFlagPlatformLeaderboardDebugLogging
local Module = {}
Module.__index = Module

function Module.new(_fetcher)
	-- upvalues: Signal (copy), Module (copy), PlatformLeaderboardConfigPollMaxJitterSeconds (copy), PlatformLeaderboardConfigPollIntervalSeconds (copy), FFlagPlatformLeaderboardDebugLogging (copy)
	local Meta = setmetatable({
		_config = nil,
		_pollTimer = nil,
		_fetcher = _fetcher,
		_configChanged = Signal.new()
	}, Module)
	local Success, Result, Result3 = pcall(_fetcher.fetchConfig)
	
	if Success and Result then
		Meta._config = Result3
	end
	local DeferredThread = nil
	
	local function pollLoop()
		-- upvalues: Meta (copy), DeferredThread (ref), PlatformLeaderboardConfigPollMaxJitterSeconds (upval), PlatformLeaderboardConfigPollIntervalSeconds (upval)
		while Meta._pollTimer == DeferredThread do
			task.wait(PlatformLeaderboardConfigPollIntervalSeconds + math.random() * PlatformLeaderboardConfigPollMaxJitterSeconds)
			local Success, Result, Result3 = pcall(Meta._fetcher.fetchConfig)
			
			if Success and Result then
				Meta:updateConfig(Result3)
			end
		end
	end
	
	DeferredThread = task.defer(function()
		-- upvalues: pollLoop (copy), Meta (copy), DeferredThread (ref), FFlagPlatformLeaderboardDebugLogging (upval)
		if not pcall(pollLoop) and Meta._pollTimer == DeferredThread then
			if FFlagPlatformLeaderboardDebugLogging then
				warn("[PlatformLeaderboard] ConfigService poll loop terminated unexpectedly")
			end
			Meta._pollTimer = nil
		end
	end)
	Meta._pollTimer = DeferredThread
	
	return Meta
end

local function configsEqual(p1, p2): boolean
	return p1 == p2 or p1 ~= nil and p2 ~= nil and (p1.leaderboardId == p2.leaderboardId and p1.unit == p2.unit)
end

function Module:updateConfig(_config)
	local Config = self._config
	
	if Config ~= _config and (Config == nil or _config == nil or (Config.leaderboardId ~= _config.leaderboardId or Config.unit ~= _config.unit)) then
		local Config1 = self._config
		self._config = _config
		self._configChanged:fire(Config1, self._config)
	end
end

function Module:getConfig()
	return self._config
end

function Module:hasActiveConfig(): boolean
	return self._config ~= nil
end

function Module:onConfigChanged(p1)
	return self._configChanged:connect(p1)
end

function Module:teardown()
	-- upvalues: FFlagPlatformLeaderboardDebugLogging (copy)
	local PollTimer = self._pollTimer
	self._pollTimer = nil
	
	if PollTimer and not pcall(task.cancel, PollTimer) and FFlagPlatformLeaderboardDebugLogging then
		warn("[PlatformLeaderboard] ConfigService teardown: failed to cancel poll timer")
	end
end

return Module