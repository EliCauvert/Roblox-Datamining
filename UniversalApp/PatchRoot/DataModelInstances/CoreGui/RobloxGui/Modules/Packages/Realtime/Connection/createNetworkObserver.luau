local SignalsModule = require(script:FindFirstAncestor("Realtime").Parent.Signals)

local function _(ConnectivityService): string
	if ConnectivityService:IsNetworkStateAvailable() then
		local NetworkStatus = ConnectivityService.NetworkStatus
		
		return if NetworkStatus == Enum.NetworkStatus.Connected then "connected" elseif NetworkStatus == Enum.NetworkStatus.Disconnected then "disconnected" else "unknown"
	else
		return "unknown"
	end
end

local _ = function()
	local Success, Result = pcall(function(): string
		local ConnectivityService = game:GetService("ConnectivityService")
		
		if ConnectivityService:IsNetworkStateAvailable() then
			local NetworkStatus = ConnectivityService.NetworkStatus
			
			return if NetworkStatus == Enum.NetworkStatus.Connected then "connected" elseif NetworkStatus == Enum.NetworkStatus.Disconnected then "disconnected" else "unknown"
		else
			return "unknown"
		end
	end)
	
	return if Success then Result else "unknown"
end

return function(Callback)
	-- upvalues: SignalsModule (copy)
	local Tbl = {}
	local Success, Result = pcall(function(): string
		local ConnectivityService = game:GetService("ConnectivityService")
		
		if ConnectivityService:IsNetworkStateAvailable() then
			local NetworkStatus = ConnectivityService.NetworkStatus
			
			return if NetworkStatus == Enum.NetworkStatus.Connected then "connected" elseif NetworkStatus == Enum.NetworkStatus.Disconnected then "disconnected" else "unknown"
		else
			return "unknown"
		end
	end)
	local Result1 = if Success then Result else "unknown"
	
	local function _(p1)
		-- upvalues: Result1 (ref), Tbl (copy)
		Result1 = p1
		
		for _, value in table.clone(Tbl) do
			value(p1)
		end
	end
	
	local Connection = nil
	pcall(function()
		-- upvalues: Connection (ref), Result1 (ref), Tbl (copy)
		Connection = game:GetService("ConnectivityService"):GetPropertyChangedSignal("NetworkStatus"):Connect(function()
			-- upvalues: Result1 (upval), Tbl (upval)
			local Success, Result = pcall(function(): string
				local ConnectivityService = game:GetService("ConnectivityService")
				
				if ConnectivityService:IsNetworkStateAvailable() then
					local NetworkStatus = ConnectivityService.NetworkStatus
					
					return if NetworkStatus == Enum.NetworkStatus.Connected then "connected" elseif NetworkStatus == Enum.NetworkStatus.Disconnected then "disconnected" else "unknown"
				else
					return "unknown"
				end
			end)
			local Result2 = if Success then Result else "unknown"
			Result1 = Result2
			
			for _, value in table.clone(Tbl) do
				value(Result2)
			end
		end)
	end)
	local v1 = true
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Callback (copy), v1 (ref), Result1 (ref), Tbl (copy)
		local IsCallbackResultMatch = Callback(p2) == Enum.ConnectionState.Connected
		
		if IsCallbackResultMatch and not v1 then
			Result1 = "connected"
			
			for _, value in table.clone(Tbl) do
				value("connected")
			end
		end
		v1 = IsCallbackResultMatch
	end)
	
	return {
		observe = function(Callback: (any) -> ())
			-- upvalues: Tbl (copy), Result1 (ref)
			table.insert(Tbl, Callback)
			Callback(Result1)
			
			return function()
				-- upvalues: Tbl (upval), Callback (copy)
				local FoundIndex: number? = table.find(Tbl, Callback)
				
				if FoundIndex then
					table.remove(Tbl, FoundIndex)
				end
			end
		end,
		dispose = function()
			-- upvalues: Effect (copy), Connection (ref), Tbl (copy)
			Effect()
			
			if Connection ~= nil then
				Connection:Disconnect()
			end
			table.clear(Tbl)
		end
	}
end