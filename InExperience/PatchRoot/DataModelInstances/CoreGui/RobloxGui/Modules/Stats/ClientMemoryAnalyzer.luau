-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local StatsService = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local BaseMemoryAnalyzerModule = require(CoreGui.RobloxGui.Modules.Stats.BaseMemoryAnalyzer)
local CommonUtilModule = require(CoreGui.RobloxGui.Modules.Common.CommonUtil)
local StatsUtilsModule = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local TreeViewItemModule = require(CoreGui.RobloxGui.Modules.Stats.TreeViewItem)

local function __GetMemoryPerformanceStatsItem() --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: StatsService (copy), StatsUtilsModule (copy)
	local PerformanceStats = StatsService and StatsService:FindFirstChild("PerformanceStats")
	
	return if PerformanceStats == nil then nil else PerformanceStats:FindFirstChild(StatsUtilsModule.StatNames[StatsUtilsModule.StatType_Memory])
end

local function __FillInMemoryUsageTreeRecursive(OrMakeChildById, Object)
	-- upvalues: StatsUtilsModule (copy), CommonUtilModule (copy), __FillInMemoryUsageTreeRecursive (copy)
	OrMakeChildById:setLabelAndValue(StatsUtilsModule.GetMemoryAnalyzerStatName(Object.Name), (Object:GetValue()))
	
	for _, Value in ipairs((CommonUtilModule.SortByName((Object:GetChildren())))) do
		__FillInMemoryUsageTreeRecursive(OrMakeChildById:getOrMakeChildById(Value.Name), Value)
	end
end

local Module = {}
setmetatable(Module, BaseMemoryAnalyzerModule)
Module.__index = Module

function Module.new(p1)
	-- upvalues: BaseMemoryAnalyzerModule (copy), Module (copy)
	local NewBaseMemoryAnalyzer = BaseMemoryAnalyzerModule.new(p1)
	setmetatable(NewBaseMemoryAnalyzer, Module)
	NewBaseMemoryAnalyzer._rootTreeViewItem = nil
	NewBaseMemoryAnalyzer._shouldListenForUpdates = false
	NewBaseMemoryAnalyzer._spawnedLoopScheduled = false
	
	return NewBaseMemoryAnalyzer
end

function Module:startListeningForUpdates()
	self._shouldListenForUpdates = true
	
	if not self._spawnedLoopScheduled then
		self._spawnedLoopScheduled = true
		spawn(function()
			-- upvalues: self (copy)
			while self._shouldListenForUpdates do
				self:refreshMemoryUsageTree()
				self:renderUpdates()
				wait(1)
			end
			self._spawnedLoopScheduled = false
		end)
	end
end

function Module:stopListeningForUpdates()
	self._shouldListenForUpdates = false
end

function Module:refreshMemoryUsageTree()
	-- upvalues: TreeViewItemModule (copy), StatsService (copy), StatsUtilsModule (copy), __FillInMemoryUsageTreeRecursive (copy), __GetMemoryPerformanceStatsItem (copy)
	if self._rootTreeViewItem == nil then
		self._rootTreeViewItem = TreeViewItemModule.new("root", nil)
	end
	local MemoryPerformanceStatsItem = __GetMemoryPerformanceStatsItem()
	
	if MemoryPerformanceStatsItem == nil then
		return nil
	else
		__FillInMemoryUsageTreeRecursive(self._rootTreeViewItem, MemoryPerformanceStatsItem)
	end
end

function Module:getMemoryUsageTree()
	return self._rootTreeViewItem
end

return Module