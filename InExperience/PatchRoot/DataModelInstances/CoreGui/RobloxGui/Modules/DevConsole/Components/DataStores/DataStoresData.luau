-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local CircularBufferModule = require(script.Parent.Parent.Parent.CircularBuffer)
local SignalModule = require(script.Parent.Parent.Parent.Signal)
local Number: number? = tonumber(settings():GetFVariable("NewDevConsoleMaxGraphCount"))
local GetClientReplicatorModule = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._dataStoresUpdated = SignalModule.new()
	T._dataStoresData = {}
	T._dataStoresDataCount = 0
	T._lastUpdateTime = 0
	T._isRunning = false
	
	return T
end

function Module:Signal()
	return self._dataStoresUpdated
end

function Module:getCurrentData()
	return self._dataStoresData, self._dataStoresDataCount
end

function Module:updateValue(p1, Value)
	-- upvalues: CircularBufferModule (copy), Number (copy)
	if not self._dataStoresData[p1] then
		local NewCircularBuffer = CircularBufferModule.new(Number)
		NewCircularBuffer:push_back({ value = Value, time = self._lastUpdateTime })
		self._dataStoresData[p1] = { max = Value, min = Value, dataSet = NewCircularBuffer }
		
		return
	end
	local DataStores = self._dataStoresData[p1]
	local Max = DataStores.max
	local Min = DataStores.min
	local Push_backResult = self._dataStoresData[p1].dataSet:push_back({ value = Value, time = self._lastUpdateTime })
	
	if Push_backResult then
		local IteratorResult = self._dataStoresData[p1].dataSet:iterator()
		local Key = IteratorResult:next()
		
		if Max == Push_backResult.value then
			Max = Min
			while Key do
				Max = Key.value < Max and Max or Key.value
				Key = IteratorResult:next()
			end
		end
		if Min == Push_backResult.value then
			Min = Max
			while Key do
				Min = Min < Key.value and Min or Key.value
				Key = IteratorResult:next()
			end
		end
	end
	self._dataStoresData[p1].max = Max < Value and Value or Max
	self._dataStoresData[p1].min = Min < Value and Min or Value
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
			local DataStoreBudget = Stats.DataStoreBudget
			self._lastUpdateTime = os.time()
			
			if DataStoreBudget then
				local _dataStoresDataCount = 0
				
				for i, Value in pairs(DataStoreBudget) do
					if type(Value) == "number" then
						self:updateValue(i, Value)
						_dataStoresDataCount += 1
					end
				end
				self._dataStoresDataCount = _dataStoresDataCount
				self._dataStoresUpdated:Fire(self._dataStoresData, self._dataStoresDataCount)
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
	end
	self._isRunning = false
end

return Module