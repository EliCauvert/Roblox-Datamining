-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local SignalModule = require(script.Parent.Parent.Parent.Signal)
local CircularBufferModule = require(script.Parent.Parent.Parent.CircularBuffer)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).MemoryFormatting.ChartHeaderNames
local Number: number? = tonumber(settings():GetFVariable("NewDevConsoleMaxGraphCount"))
local Methods = {
	[ChartHeaderNames[1]] = function(p1, p2): boolean
		return p1.name < p2.name
	end,
	[ChartHeaderNames[2]] = function(p1, p2): boolean
		return p1.dataStats.dataSet:back().data < p2.dataStats.dataSet:back().data
	end
}
local GetClientReplicatorModule = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy), ChartHeaderNames (copy)
	local T = {}
	setmetatable(T, Module)
	T._init = false
	T._isRunning = false
	T._totalMemory = 0
	T._memoryData = {}
	T._memoryDataSorted = {}
	T._coreTreeData = {}
	T._coreTreeDataSorted = {}
	T._placeTreeData = {}
	T._placeTreeDataSorted = {}
	T._placeScriptTreeData = {}
	T._placeScriptTreeDataSorted = {}
	T._coreScriptTreeData = {}
	T._coreScriptTreeDataSorted = {}
	T._treeViewUpdated = SignalModule.new()
	T._sortType = ChartHeaderNames[1]
	
	return T
end

function Module:updateEntry(Children, List, Name, Data)
	-- upvalues: CircularBufferModule (copy), Number (copy)
	if not Children[Name] then
		local NewCircularBuffer = CircularBufferModule.new(Number)
		NewCircularBuffer:push_back({ data = Data, time = self._lastUpdate })
		Children[Name] = { min = Data, max = Data, dataSet = NewCircularBuffer }
		table.insert(List, { name = Name, dataStats = Children[Name] })
		
		return
	end
	local Max = Children[Name].max
	local Min = Children[Name].min
	local Push_backResult = Children[Name].dataSet:push_back({ data = Data, time = self._lastUpdate })
	
	if Push_backResult then
		local IteratorResult = Children[Name].dataSet:iterator()
		local Key = IteratorResult:next()
		
		if Max == Push_backResult.data then
			Max = Min
			while Key do
				Max = Key.data < Max and Max or Key.data
				Key = IteratorResult:next()
			end
		end
		if Min == Push_backResult.data then
			Min = Max
			while Key do
				Min = Min < Key.data and Min or Key.data
				Key = IteratorResult:next()
			end
		end
	end
	Children[Name].max = Max < Data and Data or Max
	Children[Name].min = Min < Data and Min or Data
end

function Module:updateEntryList(CoreScriptTreeData, List, List1): number
	local Total = 0
	
	for i, Value in pairs(List1) do
		local A = Value / 1048576
		Total += A
		self:updateEntry(CoreScriptTreeData, List, i, A)
	end
	for i1, _ in pairs(CoreScriptTreeData) do
		if List1[i1] == nil then
			CoreScriptTreeData[i1] = nil
			
			for i2, Value1 in ipairs(List) do
				if i1 == Value1.name then
					table.remove(List, i2)
					break
				end
			end
		end
	end
	return Total
end

function Module:updateWithTreeStats(ServerMemoryTree)
	local Config = {
		PlaceMemory = 0,
		CoreMemory = 0,
		UntrackedMemory = 0,
		PlaceScriptMemory = 0,
		CoreScriptMemory = 0
	}
	
	for i, Value in pairs(ServerMemoryTree) do
		if i == "totalServerMemory" then
			self._totalMemory = Value / 1048576
		elseif i == "developerTags" then
			Config.PlaceMemory = self:updateEntryList(self._placeTreeData, self._placeTreeDataSorted, Value)
		elseif i == "internalCategories" then
			Config.CoreMemory = self:updateEntryList(self._coreTreeData, self._coreTreeDataSorted, Value)
		elseif i == "placeScriptMemoryCategories" then
			Config.PlaceScriptMemory = self:updateEntryList(self._placeScriptTreeData, self._placeScriptTreeDataSorted, Value)
		elseif i == "coreScriptMemoryCategories" then
			Config.CoreScriptMemory = self:updateEntryList(self._coreScriptTreeData, self._coreScriptTreeDataSorted, Value)
		end
	end
	Config.UntrackedMemory = self._totalMemory - Config.PlaceMemory - Config.CoreMemory
	
	if self._init then
		for i, Value in pairs(Config) do
			self:updateEntry(self._memoryData.Memory.children, self._memoryData.Memory.sortedChildren, i, Value)
		end
		self:updateEntry(self._memoryData, self._memoryDataSorted, "Memory", self._totalMemory)
	else
		local Children = {}
		local SortedChildren = {}
		
		for i1, Value1 in pairs(Config) do
			self:updateEntry(Children, SortedChildren, i1, Value1)
		end
		self:updateEntry(self._memoryData, self._memoryDataSorted, "Memory", self._totalMemory)
		Children.PlaceMemory.children = self._placeTreeData
		Children.PlaceMemory.sortedChildren = self._placeTreeDataSorted
		Children.CoreMemory.children = self._coreTreeData
		Children.CoreMemory.sortedChildren = self._coreTreeDataSorted
		Children.PlaceScriptMemory.children = self._placeScriptTreeData
		Children.PlaceScriptMemory.sortedChildren = self._placeScriptTreeDataSorted
		Children.CoreScriptMemory.children = self._coreScriptTreeData
		Children.CoreScriptMemory.sortedChildren = self._coreScriptTreeDataSorted
		self._memoryData.Memory.children = Children
		self._memoryData.Memory.sortedChildren = SortedChildren
		self._init = true
	end
end

function Module:totalMemSignal()
	return self._totalMemoryUpdated
end

function Module:treeUpdatedSignal()
	return self._treeViewUpdated
end

function Module:getSortType()
	return self._sortType
end

local function recursiveSort(List, p1)
	-- upvalues: recursiveSort (copy)
	table.sort(List, p1)
	
	for _, Value in pairs(List) do
		if Value.dataStats.sortedChildren then
			recursiveSort(Value.dataStats.sortedChildren, p1)
		end
	end
end

function Module:setSortType(_sortType)
	-- upvalues: Methods (copy), recursiveSort (copy)
	if Methods[_sortType] then
		self._sortType = _sortType
		recursiveSort(self._memoryDataSorted, Methods[self._sortType])
	else
		error(string.format("attempted to pass invalid sortType: %s", (tostring(_sortType))), 2)
	end
end

function Module:getMemoryData()
	return self._memoryDataSorted
end

function Module:isRunning()
	return self._isRunning
end

function Module:start()
	-- upvalues: GetClientReplicatorModule (copy)
	local ClientReplicatorModule = GetClientReplicatorModule()
	
	if ClientReplicatorModule and not self._statsListenerConnection then
		self._statsListenerConnection = ClientReplicatorModule.StatsReceived:connect(function(Stats)
			-- upvalues: self (copy)
			if not Stats.ServerMemoryTree then return end
			self._lastUpdate = os.time()
			local ServerMemoryTree = Stats.ServerMemoryTree
			
			if ServerMemoryTree then
				self:updateWithTreeStats(ServerMemoryTree)
				self._treeViewUpdated:Fire(self._memoryDataSorted)
			end
		end)
		ClientReplicatorModule:RequestServerStats(true)
		self._isRunning = true
	end
end

function Module:stop()
	-- upvalues: GetClientReplicatorModule (copy)
	local ClientReplicatorModule = GetClientReplicatorModule()
	
	if ClientReplicatorModule then
		ClientReplicatorModule:RequestServerStats(false)
		self._statsListenerConnection:Disconnect()
		self._isRunning = false
	end
end

return Module