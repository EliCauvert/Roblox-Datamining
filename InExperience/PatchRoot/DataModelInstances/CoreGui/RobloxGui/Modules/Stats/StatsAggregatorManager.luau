-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CoreGui = game:GetService("CoreGui")
local StatsUtilsModule = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local StatsAggregatorModule = require(CoreGui.RobloxGui.Modules.Stats.StatsAggregator)
local GetFFlagLazyPerfStatsInitModule = require(CoreGui.RobloxGui.Modules.Flags.GetFFlagLazyPerfStatsInit)
local Module = {}
Module.__index = Module
Module.SecondsBetweenUpdate = 1
Module.NumSamplesToKeep = 20
local NewResult = nil

function Module.getSingleton()
	-- upvalues: NewResult (ref), Module (copy), GetFFlagLazyPerfStatsInitModule (copy)
	if NewResult == nil then
		NewResult = Module.__new()
		
		if not GetFFlagLazyPerfStatsInitModule() then
			NewResult:StartListening()
		end
	end
	return NewResult
end

function Module.__new()
	-- upvalues: Module (copy), StatsUtilsModule (copy), StatsAggregatorModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._statsAggregators = {}
	
	for _, AllStatType in ipairs(StatsUtilsModule.AllStatTypes) do
		T._statsAggregators[AllStatType] = StatsAggregatorModule.new(AllStatType, Module.NumSamplesToKeep, Module.SecondsBetweenUpdate)
	end
	return T
end

function Module.StartListening(p1)
	for _, StatsAggregator in pairs(p1._statsAggregators) do
		StatsAggregator:StartListening()
	end
end

function Module.StopListening(p2)
	for _, StatsAggregator in pairs(p2._statsAggregators) do
		StatsAggregator:StopListening()
	end
end

function Module.GetAggregator(p3, p4)
	return p3._statsAggregators[p4]
end

return Module