-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Signal = require(script:FindFirstAncestor("RealtimeDelivery").Parent.AppCommonLib).Signal
local HttpService = game:GetService("HttpService")
local Module = {}
Module.__index = Module

function Module:observeEvent(p1, Callback)
	-- upvalues: Signal (copy)
	assert(type(p1) == "string", "Expected namespace to be a string")
	assert(type(Callback) == "function", "Expected callback to be a function")
	local Namespace = self.namespaceTable[p1]
	
	if Namespace == nil then
		Namespace = Signal.new()
		self.namespaceTable[p1] = Namespace
	end
	return Namespace:connect(Callback)
end

function Module.new(NotificationService)
	-- upvalues: Module (copy), HttpService (copy)
	local Config = { namespaceTable = {} }
	setmetatable(Config, Module)
	Config.connections = {
		NotificationService.RobloxEventReceived:Connect(function(EventData)
			-- upvalues: Config (copy), HttpService (upval)
			local Namespace = Config.namespaceTable[EventData.namespace]
			
			if Namespace == nil then return end
			local T = nil
			if EventData.detail and EventData.detail ~= "" then
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), EventData (copy)
					return HttpService:JSONDecode(EventData.detail)
				end)
				T = Success and Result or EventData.detail
			else
				T = {}
			end
			Namespace:fire(T, EventData.detailType)
		end),
		NotificationService.RobloxConnectionChanged:Connect(function(ConnectionName, ConnectionState, SequenceNumber, NamespaceSequenceNumbers)
			-- upvalues: Config (copy), HttpService (upval)
			local Namespace = Config.namespaceTable[ConnectionName]
			
			if Namespace == nil then return end
			local v1 = nil
			
			if NamespaceSequenceNumbers then
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), NamespaceSequenceNumbers (copy)
					return HttpService:JSONDecode(NamespaceSequenceNumbers)
				end)
				v1 = if Success then Result else {}
			end
			Namespace:fire(ConnectionState, SequenceNumber, v1)
		end)
	}
	
	return Config
end

return Module