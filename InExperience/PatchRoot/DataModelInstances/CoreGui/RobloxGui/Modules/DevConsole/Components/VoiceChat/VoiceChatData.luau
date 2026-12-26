-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SignalModule = require(script.Parent.Parent.Parent.Signal)
local VoiceChatService = game:GetService("VoiceChatService")
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._statsUpdated = SignalModule.new()
	T._statsData = {}
	T._isRunning = false
	
	return T
end

function Module:Signal()
	return self._statsUpdated
end

function Module:getCurrentData()
	return self._statsData
end

function Module:isRunning()
	return self._isRunning
end

function Module:start()
	-- upvalues: VoiceChatService (copy)
	if VoiceChatService and not self._statsListenerConnection then
		self._statsListenerConnection = VoiceChatService.VoiceChatStatsCollected:Connect(function()
			-- upvalues: self (copy), VoiceChatService (upval)
			self._statsData = VoiceChatService:lastVoiceChatStats()
			self._statsUpdated:Fire(self._statsData)
		end)
		self._isRunning = true
	end
end

function Module:stop()
	self._isRunning = false
	
	if self._statsListenerConnection then
		self._statsListenerConnection:Disconnect()
	end
end

return Module