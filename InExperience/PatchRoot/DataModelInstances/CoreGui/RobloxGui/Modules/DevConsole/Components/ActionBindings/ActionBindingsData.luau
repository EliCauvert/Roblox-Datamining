-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local ContextActionService = game:GetService("ContextActionService")
local SignalModule = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).ActionBindingsFormatting.ChartHeaderNames
local Methods = {
	[ChartHeaderNames[1]] = function(p1, p2): boolean
		return p1.counter < p2.counter
	end,
	[ChartHeaderNames[2]] = function(p1, p2): boolean
		return if p1.actionInfo.priorityLevel == p2.actionInfo.priorityLevel then p1.counter < p2.counter else p1.actionInfo.priorityLevel < p2.actionInfo.priorityLevel
	end,
	[ChartHeaderNames[3]] = function(p1, p2)
		return if p1.actionInfo.isCore == p2.actionInfo.isCore then p1.counter < p2.counter else p1.actionInfo.isCore
	end,
	[ChartHeaderNames[4]] = function(p1, p2): boolean
		return p1.name:lower() < p2.name:lower()
	end,
	[ChartHeaderNames[5]] = function(p1, p2): boolean
		return tostring(p1.actionInfo.inputTypes[1]) < tostring(p2.actionInfo.inputTypes[1])
	end
}
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy), ChartHeaderNames (copy)
	local T = {}
	setmetatable(T, Module)
	T._bindingsUpdated = SignalModule.new()
	T._bindingsData = {}
	T._bindingCounter = 0
	T._sortedBindingData = {}
	T._sortType = ChartHeaderNames[1]
	T._isRunning = false
	
	return T
end

function Module:setSortType(_sortType)
	-- upvalues: Methods (copy)
	if Methods[_sortType] then
		self._sortType = _sortType
		table.sort(self._sortedBindingData, Methods[self._sortType])
		self._bindingsUpdated:Fire(self._sortedBindingData)
	else
		error(string.format("attempted to pass invalid sortType: %s", (tostring(_sortType))), 2)
	end
end

function Module:getSortType()
	return self._sortType
end

function Module:Signal()
	return self._bindingsUpdated
end

function Module:getCurrentData()
	return self._sortedBindingData
end

function Module:updateBindingDataEntry(Name, p1)
	if p1 == nil then
		self._bindingsData[Name] = nil
		
		for i, Value in pairs(self._sortedBindingData) do
			if Value.name == Name then
				table.remove(self._sortedBindingData, i)
				break
			end
		end
	elseif self._bindingsData[Name] then
		self._bindingsData[Name] = p1
	else
		self._bindingCounter += 1
		self._bindingsData[Name] = p1
		table.insert(self._sortedBindingData, {
			name = Name,
			actionInfo = self._bindingsData[Name],
			counter = self._bindingCounter
		})
	end
end

function Module:isRunning()
	return self._isRunning
end

function Module:start()
	-- upvalues: ContextActionService (copy)
	for i, Value in pairs((ContextActionService:GetAllBoundActionInfo())) do
		Value.isCore = false
		self:updateBindingDataEntry(i, Value)
	end
	for i1, Value1 in pairs((ContextActionService:GetAllBoundCoreActionInfo())) do
		Value1.isCore = true
		self:updateBindingDataEntry(i1, Value1)
	end
	if not self._actionChangedConnection then
		self._actionChangedConnection = ContextActionService.BoundActionChanged:connect(function(ActionChanged, ChangeName, ChangeTable)
			-- upvalues: self (copy)
			self:updateBindingDataEntry(ActionChanged, nil)
			self:updateBindingDataEntry(ChangeName, ChangeTable)
			self._bindingsUpdated:Fire(self._sortedBindingData)
		end)
	end
	if not self._actionAddedConnection then
		self._actionAddedConnection = ContextActionService.BoundActionAdded:connect(function(ActionAdded, _, FunctionInfoTable, IsCore)
			-- upvalues: self (copy)
			FunctionInfoTable.isCore = IsCore
			self:updateBindingDataEntry(ActionAdded, FunctionInfoTable)
			self._bindingsUpdated:Fire(self._sortedBindingData)
		end)
	end
	if not self._actionRemovedConnection then
		self._actionRemovedConnection = ContextActionService.BoundActionRemoved:connect(function(ActionRemoved, _, _)
			-- upvalues: self (copy)
			self:updateBindingDataEntry(ActionRemoved, nil)
			self._bindingsUpdated:Fire(self._sortedBindingData)
		end)
	end
	self._isRunning = true
end

function Module:stop()
	if self.actionChangedConnector then
		self.actionChangedConnector:Disconnect()
		self.actionChangedConnector = nil
	end
	if self.actionAddedConnector then
		self.actionAddedConnector:Disconnect()
		self.actionAddedConnector = nil
	end
	if self.actionRemovedConnector then
		self.actionRemovedConnector:Disconnect()
		self.actionRemovedConnector = nil
	end
	self._isRunning = false
end

return Module