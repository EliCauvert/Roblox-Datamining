-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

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
	T._serverStatsUpdated = SignalModule.new()
	T._serverStatsPing = SignalModule.new()
	T._serverStatsData = {}
	T._serverStatsDataCount = 0
	T._lastUpdateTime = 0
	T._isRunning = false
	
	return T
end

function Module:avgPing()
	return self._serverStatsPing
end

function Module:Signal()
	return self._serverStatsUpdated
end

function Module:getCurrentData()
	return self._serverStatsData
end

function Module:updateValue(p1, Value)
	-- upvalues: CircularBufferModule (copy), Number (copy)
	if not self._serverStatsData[p1] then
		local NewCircularBuffer = CircularBufferModule.new(Number)
		NewCircularBuffer:push_back({ value = Value, time = self._lastUpdateTime })
		self._serverStatsData[p1] = { max = Value, min = Value, dataSet = NewCircularBuffer }
		
		return
	end
	local ServerStats = self._serverStatsData[p1]
	local Max = ServerStats.max
	local Min = ServerStats.min
	local Push_backResult = self._serverStatsData[p1].dataSet:push_back({ value = Value, time = self._lastUpdateTime })
	
	if Push_backResult then
		local IteratorResult = self._serverStatsData[p1].dataSet:iterator()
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
	self._serverStatsData[p1].max = Max < Value and Value or Max
	self._serverStatsData[p1].min = Min < Value and Min or Value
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
			if Stats then
				self._lastUpdateTime = os.time()
				local _serverStatsDataCount = 0
				
				for i, Stat in pairs(Stats) do
					if type(Stat) == "number" then
						self:updateValue(i, Stat)
						_serverStatsDataCount += 1
					end
				end
				self._serverStatsDataCount = _serverStatsDataCount
				self._serverStatsUpdated:Fire(self._serverStatsData)
				
				if self._serverStatsData["Avg Data Ping ms"] then
					self._serverStatsPing:Fire(self._serverStatsData["Avg Data Ping ms"].dataSet:back().value)
				end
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