-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Module = {}
Module.__index = Module

local function pcallOrWarn(Str, OnConnected, ...)
	local Success, Result = pcall(OnConnected, ...)
	
	if not Success then
		warn(`TopicSource: {Str} failed: {Result}`)
	end
end

local function connectIfPresent(List, NotificationService, Str, Callback) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	local Success, Result = pcall(function()
		-- upvalues: NotificationService (copy), Str (copy)
		return NotificationService[Str]
	end)
	
	if Success and Result then
		table.insert(List, Result:Connect(Callback))
	end
end

local function isTokenExpiry(p1): boolean
	return type(p1) == "table" and (type(p1.token) == "string" and type(p1.shouldExchange) == "boolean") and type(p1.isSubscribable) == "boolean"
end

local function isSubscriptionError(p1): boolean
	return type(p1) == "table" and (type(p1.token) == "string" and type(p1.errorCode) == "string") and type(p1.shouldRetry) == "boolean"
end

function Module.new(_notificationService)
	-- upvalues: Module (copy)
	return (setmetatable({
		_connections = nil,
		_notificationService = _notificationService
	}, Module))
end

function Module:subscribe(Token, p1)
	-- upvalues: pcallOrWarn (copy)
	local NotificationService = self._notificationService
	pcallOrWarn("SubscribeToTopic", function()
		-- upvalues: NotificationService (copy), Token (copy), p1 (copy)
		NotificationService:SubscribeToTopic(Token, p1 or "")
	end)
end

function Module:unsubscribe(Token)
	-- upvalues: pcallOrWarn (copy)
	local NotificationService = self._notificationService
	pcallOrWarn("UnsubscribeFromTopic", function()
		-- upvalues: NotificationService (copy), Token (copy)
		NotificationService:UnsubscribeFromTopic(Token)
	end)
end

function Module:startListening(p1)
	-- upvalues: pcallOrWarn (copy), connectIfPresent (copy)
	if self._connections then return end
	local OnNotification = p1.onNotification
	local OnConnected = p1.onConnected
	local OnTokenExpiry = p1.onTokenExpiry
	local OnSubscriptionError = p1.onSubscriptionError
	local NotificationService = self._notificationService
	local _connections = {
		NotificationService.TopicNotificationReceived:Connect(function(EventData)
			-- upvalues: pcallOrWarn (upval), OnNotification (copy)
			if type(EventData) == "table" and type(EventData.topicId) == "string" then
				pcallOrWarn("onNotification", OnNotification, EventData.topicId, if type(EventData.detail) == "string" then EventData.detail else "")
			end
		end),
		NotificationService.RobloxConnectionChanged:Connect(function(ConnectionName, ConnectionState)
			-- upvalues: pcallOrWarn (upval), OnConnected (copy)
			if ConnectionName == "signalR" and ConnectionState == Enum.ConnectionState.Connected then
				pcallOrWarn("onConnected", OnConnected)
			end
		end)
	}
	self._connections = _connections
	
	if OnTokenExpiry then
		local function Callback(p2)
			-- upvalues: pcallOrWarn (upval), OnTokenExpiry (copy)
			if type(p2) == "table" and (type(p2.token) == "string" and (type(p2.shouldExchange) == "boolean" and type(p2.isSubscribable) == "boolean")) then
				pcallOrWarn("onTokenExpiry", OnTokenExpiry, p2.token, p2.shouldExchange, p2.isSubscribable, p2.subscriptionActive == true)
			end
		end
		
		local Str = "TopicTokenExpiry"
		connectIfPresent(_connections, NotificationService, Str, Callback)
	end
	if OnSubscriptionError then
		local function Callback(p2)
			-- upvalues: pcallOrWarn (upval), OnSubscriptionError (copy)
			if type(p2) == "table" and (type(p2.token) == "string" and (type(p2.errorCode) == "string" and type(p2.shouldRetry) == "boolean")) then
				pcallOrWarn("onSubscriptionError", OnSubscriptionError, p2.token, p2.errorCode, p2.shouldRetry)
			end
		end
		
		local Str1 = "TopicSubscriptionError"
		connectIfPresent(_connections, NotificationService, Str1, Callback)
	end
end

function Module:stopListening()
	local Connections = self._connections
	
	if Connections == nil then return end
	self._connections = nil
	
	for _, Connection in Connections do
		Connection:Disconnect()
	end
end

return Module