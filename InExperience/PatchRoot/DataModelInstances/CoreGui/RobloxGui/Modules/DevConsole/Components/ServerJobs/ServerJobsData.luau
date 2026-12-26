-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local CircularBufferModule = require(script.Parent.Parent.Parent.CircularBuffer)
local SignalModule = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).ServerJobsFormatting.ChartHeaderNames
local Number: number? = tonumber(settings():GetFVariable("NewDevConsoleMaxGraphCount"))
local Methods = {
	[ChartHeaderNames[1]] = function(p1, p2): boolean
		return p1.name < p2.name
	end,
	[ChartHeaderNames[2]] = function(p1, p2): boolean
		return p1.dataStats.dataSet:back().data[1] < p2.dataStats.dataSet:back().data[1]
	end,
	[ChartHeaderNames[3]] = function(p1, p2): boolean
		return p1.dataStats.dataSet:back().data[2] < p2.dataStats.dataSet:back().data[2]
	end,
	[ChartHeaderNames[4]] = function(p1, p2): boolean
		return p1.dataStats.dataSet:back().data[3] < p2.dataStats.dataSet:back().data[3]
	end
}
local MinOfTableModule = require(script.Parent.Parent.Parent.Util.minOfTable)
local MaxOfTableModule = require(script.Parent.Parent.Parent.Util.maxOfTable)
local GetClientReplicatorModule = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy), ChartHeaderNames (copy)
	local T = {}
	setmetatable(T, Module)
	T._serverJobsUpdated = SignalModule.new()
	T._serverJobsData = {}
	T._sortedJobsData = {}
	T._sortType = ChartHeaderNames[1]
	T._lastUpdate = 0
	T._isRunning = false
	
	return T
end

function Module:setSortType(_sortType)
	-- upvalues: Methods (copy)
	if Methods[_sortType] then
		self._sortType = _sortType
		table.sort(self._sortedJobsData, Methods[self._sortType])
	else
		error(string.format("attempted to pass invalid sortType: %s", (tostring(_sortType))), 2)
	end
end

function Module:getSortType()
	return self._sortType
end

function Module:Signal()
	return self._serverJobsUpdated
end

function Module:getCurrentData()
	return self._sortedJobsData
end

function Module:updateServerJobsData(Jobs)
	-- upvalues: CircularBufferModule (copy), Number (copy), MaxOfTableModule (copy), MinOfTableModule (copy)
	self._lastUpdate = os.time()
	
	for Name, Job in pairs(Jobs) do
		if not self._serverJobsData[Name] then
			local NewCircularBuffer = CircularBufferModule.new(Number)
			NewCircularBuffer:push_back({ data = Job, time = self._lastUpdate })
			self._serverJobsData[Name] = { max = Job, min = Job, dataSet = NewCircularBuffer }
			table.insert(self._sortedJobsData, { name = Name, dataStats = self._serverJobsData[Name] })
			continue
		end
		local T = {}
		
		for i, Value in pairs(self._serverJobsData[Name].max) do
			T[i] = Value
		end
		local T1 = {}
		
		for i1, Value1 in pairs(self._serverJobsData[Name].min) do
			T1[i1] = Value1
		end
		local Push_backResult = self._serverJobsData[Name].dataSet:push_back({ data = Job, time = self._lastUpdate })
		
		if Push_backResult then
			for i2, Entry in pairs(Push_backResult.data) do
				if T[i2] == Entry then
					local IteratorResult = self._serverJobsData[Name].dataSet:iterator()
					local Key = IteratorResult:next()
					T[i2] = T1[i2]
					while Key do
						T[i2] = Key.data[i2] < T[i2] and T[i2] or Key.data[i2]
						Key = IteratorResult:next()
					end
				end
			end
			for i3, Entry1 in pairs(Push_backResult.data) do
				if T1[i3] == Entry1 then
					local IteratorResult = self._serverJobsData[Name].dataSet:iterator()
					local Key = IteratorResult:next()
					T1[i3] = T[i3]
					while Key do
						T1[i3] = T1[i3] < Key.data[i3] and T1[i3] or Key.data[i3]
						Key = IteratorResult:next()
					end
				end
			end
		end
		self._serverJobsData[Name].max = MaxOfTableModule(T, Job)
		self._serverJobsData[Name].min = MinOfTableModule(T1, Job)
	end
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
			local Jobs = Stats.Jobs
			
			if Jobs then
				self:updateServerJobsData(Jobs)
				self._serverJobsUpdated:Fire(self._sortedJobsData)
			end
		end)
		ClientReplicatorModule:RequestServerStats(true)
		self._isRunning = true
	end
end

function Module:stop()
	if self._statsListenerConnection then
		self._statsListenerConnection:Disconnect()
		self._statsListenerConnection = nil
		self._isRunning = false
	end
end

return Module