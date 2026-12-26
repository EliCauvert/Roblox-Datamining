-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local StatsUtilsModule = require(game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsUtils)
local Module = {}
Module.__index = Module

function Module.new(_statType, _numSamples: number, _pauseBetweenSamples)
	-- upvalues: Module (copy), StatsUtilsModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._statType = _statType
	T._numSamples = _numSamples
	T._pauseBetweenSamples = _pauseBetweenSamples
	T._statName = StatsUtilsModule.StatNames[T._statType]
	T._statMaxName = StatsUtilsModule.StatMaxNames[T._statType]
	T._samples = {}
	
	for i = 0, _numSamples - 1 do
		T._samples[i] = 0
	end
	T._oldestIndex = 0
	T._listeners = {}
	T._nextListenerId = 1001
	
	return T
end

function Module:AddListener(p1)
	local NextListenerId = self._nextListenerId
	self._nextListenerId += 1
	self._listeners[NextListenerId] = p1
	
	return NextListenerId
end

function Module:RemoveListener(p1)
	self._listeners[p1] = nil
end

function Module._notifyAllListeners(p1)
	for _, Listener in pairs(p1._listeners) do
		Listener()
	end
end

function Module:StartListening()
	if self._listening ~= true then
		spawn(function()
			-- upvalues: self (copy)
			self._listening = true
			while self._listening do
				self:_storeStatValue((self:_getStatValue()))
				self:_notifyAllListeners()
				wait(self._pauseBetweenSamples)
			end
		end)
	end
end

function Module:StopListening()
	self._listening = false
end

function Module:GetValues()
	local Samples = {}
	
	for i = 0, self._numSamples - 1 do
		Samples[i + 1] = self._samples[(self._oldestIndex + i) % self._numSamples]
	end
	return Samples
end

function Module:GetAverage()
	local NewSample = 0
	
	for i = 0, self._numSamples - 1 do
		NewSample += self._samples[i]
	end
	return NewSample / self._numSamples
end

function Module:GetLatestValue()
	return self._samples[(self._oldestIndex + self._numSamples - 1) % self._numSamples]
end

function Module:_storeStatValue(StatValue)
	self._samples[self._oldestIndex] = StatValue
	self._oldestIndex = (self._oldestIndex + 1) % self._numSamples
end

function Module:_getStatValue()
	local StatsService = game:GetService("Stats")
	
	if StatsService == nil then
		return 0
	end
	local PerformanceStats = StatsService:FindFirstChild("PerformanceStats")
	
	if PerformanceStats == nil then
		return 0
	end
	local StatName = PerformanceStats:FindFirstChild(self._statName)
	
	if StatName == nil then
		return 0
	else
		return StatName:GetValue()
	end
end

function Module:GetTarget()
	local StatsService = game:GetService("Stats")
	
	if StatsService == nil then
		return 0
	end
	local PerformanceStats = StatsService:FindFirstChild("PerformanceStats")
	
	if PerformanceStats == nil then
		return 0
	end
	local StatMaxName = PerformanceStats:FindFirstChild(self._statMaxName)
	
	if StatMaxName == nil then
		return 0
	else
		return StatMaxName:GetValue()
	end
end

return Module