-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local RunService = game:GetService("RunService")

local function createTicker(p1)
	-- upvalues: RunService (copy)
	local StepSignal = if p1 == nil then nil else p1.stepSignal
	local Clock = (if p1 == nil then nil else p1.clock) or os.clock
	local List = {}
	local Connection = nil
	
	local function connectIfNeeded() --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Connection (ref), List (copy), StepSignal (copy), RunService (upval), Clock (copy)
		if Connection == nil and #List ~= 0 then
			Connection = (StepSignal or RunService.PreRender):Connect(function()
				-- upvalues: Clock (upval), List (upval)
				local ClockResult = Clock()
				
				for _, Value in table.clone(List) do
					Value(ClockResult)
				end
			end)
		end
	end
	
	local function disconnectIfEmpty() --[[ Line: 58 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Connection (ref), List (copy)
		if Connection ~= nil and #List == 0 then
			Connection:Disconnect()
			Connection = nil
		end
	end
	
	return {
		add = function(Value)
			-- upvalues: List (copy), Connection (ref), StepSignal (copy), RunService (upval), Clock (copy), connectIfNeeded (copy), disconnectIfEmpty (copy)
			table.insert(List, Value)
			connectIfNeeded()
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), List (upval), Value (copy), Connection (upval), disconnectIfEmpty (upval)
				if Flag then return end
				Flag = true
				local FoundIndex: number? = table.find(List, Value)
				
				if FoundIndex ~= nil then
					table.remove(List, FoundIndex)
				end
				disconnectIfEmpty()
			end
		end,
		step = function(p2)
			-- upvalues: Clock (copy), List (copy)
			local p3 = p2 or Clock()
			
			for _, Value in table.clone(List) do
				Value(p3)
			end
		end,
		getActiveCount = function(): number
			-- upvalues: List (copy)
			return #List
		end,
		isConnected = function(): boolean
			-- upvalues: Connection (ref)
			return Connection ~= nil
		end
	}
end

return { createTicker = createTicker, shared = createTicker() }