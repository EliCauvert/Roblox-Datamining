local Parent = script:FindFirstAncestor("Realtime").Parent
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local SignalsModule = require(Parent.Signals)
local CallGuardedModule = require(Parent.Host.callGuarded)
local ParseDetailModule = require(script.Parent.parseDetail)

local function _(p1)
	if type(p1) == "table" then
		local SequenceNumber = p1.SequenceNumber
		
		return if type(SequenceNumber) == "number" then SequenceNumber else nil
	else
		return nil
	end
end

local _ = function(p1)
	-- upvalues: TryJsonDecodeFunction (copy)
	if p1 == nil then
		return nil
	else
		local TryJsonDecodeResult = TryJsonDecodeFunction(p1)
		
		return if type(TryJsonDecodeResult) == "table" then TryJsonDecodeResult else {}
	end
end

return function(NotificationService, Callback, p1)
	-- upvalues: SignalsModule (copy), CallGuardedModule (copy), ParseDetailModule (copy), TryJsonDecodeFunction (copy)
	local Tbl = {}
	local Signal, Signal2 = SignalsModule.createSignal(Enum.ConnectionState.Connected)
	
	local function _(p2, p3)
		-- upvalues: Callback (copy), CallGuardedModule (upval), p1 (copy)
		if not Callback(false) then return end
		local OnResync = p2.handlers.onResync
		
		if OnResync ~= nil then
			CallGuardedModule(p1, "Realtime.onResync", OnResync, p3)
		end
	end
	
	local RobloxEventReceivedConnection = NotificationService.RobloxEventReceived:Connect(function(EventData)
		-- upvalues: Tbl (copy), Callback (copy), ParseDetailModule (upval), CallGuardedModule (upval), p1 (copy)
		local Entry = Tbl[EventData.namespace]
		
		if Entry == nil or not Callback(false) then return end
		local ParseDetailModuleResult = ParseDetailModule(EventData.detail)
		local LastSequence = nil
		
		if type(ParseDetailModuleResult) == "table" then
			local SequenceNumber = ParseDetailModuleResult.SequenceNumber
			LastSequence = if type(SequenceNumber) == "number" then SequenceNumber else nil
		else
			LastSequence = nil
		end
		for _, value in table.clone(Entry) do
			if LastSequence ~= nil and (value.lastSequence == nil or value.lastSequence < LastSequence) then
				value.lastSequence = LastSequence
			end
			local OnEvent = value.handlers.onEvent
			
			if OnEvent ~= nil then
				CallGuardedModule(p1, "Realtime.onEvent", OnEvent, ParseDetailModuleResult, EventData.detailType)
			end
		end
	end)
	local RobloxConnectionChangedConnection = NotificationService.RobloxConnectionChanged:Connect(function(ConnectionName, ConnectionState, _, NamespaceSequenceNumbers)
		-- upvalues: Signal2 (copy), TryJsonDecodeFunction (upval), Tbl (copy), Callback (copy), CallGuardedModule (upval), p1 (copy)
		if ConnectionName ~= "signalR" then return end
		Signal2(ConnectionState)
		local v1 = nil
		
		if NamespaceSequenceNumbers == nil then
			v1 = nil
		else
			local TryJsonDecodeResult = TryJsonDecodeFunction(NamespaceSequenceNumbers)
			v1 = if type(TryJsonDecodeResult) == "table" then TryJsonDecodeResult else {}
		end
		for i, value in table.clone(Tbl) do
			local v2 = if v1 == nil then nil else v1[i]
			local LastSequence = if type(v2) == "number" then v2 else nil
			for _, value1 in table.clone(value) do
				local NoLastSequence: boolean = LastSequence ~= nil and (value1.lastSequence == nil or value1.lastSequence ~= LastSequence)
				
				if LastSequence ~= nil then
					value1.lastSequence = LastSequence
				end
				if ConnectionState == Enum.ConnectionState.Disconnected then
					value1.didDisconnect = true
				elseif ConnectionState == Enum.ConnectionState.Connected then
					if value1.didDisconnect then
						value1.didDisconnect = false
						
						if Callback(false) then
							local OnResync = value1.handlers.onResync
							
							if OnResync ~= nil then
								CallGuardedModule(p1, "Realtime.onResync", OnResync, "reconnected")
							end
						end
					end
					if NoLastSequence and Callback(false) then
						local OnResync = value1.handlers.onResync
						
						if OnResync ~= nil then
							CallGuardedModule(p1, "Realtime.onResync", OnResync, "missedEvents")
						end
					end
				end
			end
		end
	end)
	
	local function resyncAll()
		-- upvalues: Tbl (copy), Callback (copy), CallGuardedModule (upval), p1 (copy)
		for _, value in table.clone(Tbl) do
			for _, value1 in table.clone(value) do
				if Callback(false) then
					local OnResync = value1.handlers.onResync
					
					if OnResync ~= nil then
						CallGuardedModule(p1, "Realtime.onResync", OnResync, "resumed")
					end
				end
			end
		end
	end
	
	local CallbackResult = Callback(false)
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Callback (copy), CallbackResult (ref), resyncAll (copy)
		local CallbackResult1 = Callback(p2)
		
		if CallbackResult1 and not CallbackResult then
			resyncAll()
		end
		CallbackResult = CallbackResult1
	end)
	
	return {
		subscribe = function(Key, Handlers)
			-- upvalues: Signal (copy), Tbl (copy)
			local config = {
				lastSequence = nil,
				handlers = Handlers,
				didDisconnect = Signal(false) == Enum.ConnectionState.Disconnected
			}
			local Entry = Tbl[Key]
			
			if Entry == nil then
				Entry = {}
				Tbl[Key] = Entry
			end
			table.insert(Entry, config)
			
			return function()
				-- upvalues: Tbl (upval), Key (copy), config (copy)
				local Entry = Tbl[Key]
				local FoundIndex = if Entry == nil then nil else table.find(Entry, config)
				
				if Entry ~= nil and FoundIndex ~= nil then
					table.remove(Entry, FoundIndex)
					
					if #Entry == 0 then
						Tbl[Key] = nil
					end
				end
			end
		end,
		getConnectionState = Signal,
		dispose = function()
			-- upvalues: RobloxEventReceivedConnection (copy), RobloxConnectionChangedConnection (copy), Effect (copy), Tbl (copy)
			RobloxEventReceivedConnection:Disconnect()
			RobloxConnectionChangedConnection:Disconnect()
			Effect()
			table.clear(Tbl)
		end
	}
end