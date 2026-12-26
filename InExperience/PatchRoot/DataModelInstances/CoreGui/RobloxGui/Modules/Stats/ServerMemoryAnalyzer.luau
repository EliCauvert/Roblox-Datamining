-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CoreGui = game:GetService("CoreGui")
local BaseMemoryAnalyzerModule = require(CoreGui.RobloxGui.Modules.Stats.BaseMemoryAnalyzer)
local TreeViewItemModule = require(CoreGui.RobloxGui.Modules.Stats.TreeViewItem)
local _ = require(CoreGui.RobloxGui.Modules.Common.CommonUtil)

local function __ReadAndSumValues(CoreTreeViewItem, List): number
	local Total = 0
	
	for i, Value in pairs(List) do
		local A = Value / 1048576
		Total += A
		CoreTreeViewItem:getOrMakeChildById(i):setLabelAndValue(i, A)
	end
	return Total
end

local Module = {}
setmetatable(Module, BaseMemoryAnalyzerModule)
Module.__index = Module

function Module.new(p1)
	-- upvalues: BaseMemoryAnalyzerModule (copy), Module (copy)
	local NewBaseMemoryAnalyzer = BaseMemoryAnalyzerModule.new(p1)
	setmetatable(NewBaseMemoryAnalyzer, Module)
	NewBaseMemoryAnalyzer._cachedRootTreeViewItem = nil
	NewBaseMemoryAnalyzer._coreTreeViewItem = nil
	NewBaseMemoryAnalyzer._placeTreeViewItem = nil
	NewBaseMemoryAnalyzer._untrackedTreeViewItem = nil
	NewBaseMemoryAnalyzer._isVisible = false
	
	return NewBaseMemoryAnalyzer
end

function Module:filterServerMemoryTreeStats(p1)
	return if p1.ServerMemoryTree == nil then {} else p1.ServerMemoryTree
end

function Module:updateWithTreeStats(List)
	-- upvalues: TreeViewItemModule (copy), __ReadAndSumValues (copy)
	local A = 0
	
	if self._cachedRootTreeViewItem == nil then
		self._cachedRootTreeViewItem = TreeViewItemModule.new("root", nil)
		self._coreTreeViewItem = self._cachedRootTreeViewItem:getOrMakeChildById("CoreMemory")
		self._placeTreeViewItem = self._cachedRootTreeViewItem:getOrMakeChildById("PlaceMemory")
		self._untrackedTreeViewItem = self._cachedRootTreeViewItem:getOrMakeChildById("UntrackedMemory")
	end
	for i, Value in pairs(List) do
		if i == "totalServerMemory" then
			A = Value / 1048576
		elseif i == "developerTags" then
			self._placeTreeViewItem:setLabelAndValue("PlaceMemory", (__ReadAndSumValues(self._placeTreeViewItem, Value)))
		elseif i == "internalCategories" then
			self._coreTreeViewItem:setLabelAndValue("CoreMemory", (__ReadAndSumValues(self._coreTreeViewItem, Value)))
		end
	end
	self._cachedRootTreeViewItem:setLabelAndValue("Memory", A)
	self._untrackedTreeViewItem:setLabelAndValue("UntrackedMemory", A - (self._coreTreeViewItem:getValue() + self._placeTreeViewItem:getValue()))
	self:renderUpdates()
end

function Module:getMemoryUsageTree()
	return self._cachedRootTreeViewItem
end

function Module:setVisible(_isVisible)
	self._isVisible = _isVisible
	
	if self._isVisible then
		self:renderUpdates()
	end
end

return Module