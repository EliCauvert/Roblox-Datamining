-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = game:GetService("ScriptContext")
local HttpService = game:GetService("HttpService")
local SignalModule = require(script.Parent.Parent.Parent.Signal)
local GetClientReplicatorModule = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._serverStatsUpdated = SignalModule.new()
	T._serverStatsData = {}
	T._isRunning = false
	
	return T
end

function Module:Signal()
	return self._serverStatsUpdated
end

function Module:getCurrentData()
	return self._serverStatsData
end

function Module:isRunning()
	return self._isRunning
end

function Module:start()
	-- upvalues: GetClientReplicatorModule (copy), HttpService (copy)
	local ClientReplicatorModule = GetClientReplicatorModule()
	
	if ClientReplicatorModule and not self._statsListenerConnection then
		self._statsListenerConnection = ClientReplicatorModule.StatsReceived:connect(function(Stats)
			-- upvalues: self (copy), HttpService (upval)
			if Stats and Stats.ServerLuauHeapData and #Stats.ServerLuauHeapData > 0 then
				self._serverStatsData = HttpService:JSONDecode(Stats.ServerLuauHeapData)
				self._serverStatsUpdated:Fire(self._serverStatsData)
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