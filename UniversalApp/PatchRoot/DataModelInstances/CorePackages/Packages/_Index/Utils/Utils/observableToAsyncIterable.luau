-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Boolean = require((nil).LuauPolyfill).Boolean

return {
	observableToAsyncIterable = function(p1)
		-- upvalues: Boolean (copy)
		local List = {}
		local List1 = {}
		local Flag = true
		
		local function pushValue(Value)
			-- upvalues: List (copy), List1 (copy)
			if List.length == 0 then
				table.insert(List1, { done = false, value = Value })
			else
				table.remove(List, 1)({ done = false, value = Value })
			end
		end
		
		local function pushError(p2)
			-- upvalues: List (copy), List1 (copy)
			if List.length == 0 then
				table.insert(List1, { done = false, value = { errors = { p2 } } })
			else
				table.remove(List, 1)({ done = false, value = { errors = { p2 } } })
			end
		end
		
		local function pushDone()
			-- upvalues: List (copy), List1 (copy)
			if List.length == 0 then
				table.insert(List1, { done = true })
			else
				table.remove(List, 1)({ done = true })
			end
		end
		
		local function pullValue()
			-- upvalues: List1 (copy), List (copy)
			return Promise.new(function(Callback: (any) -> ())
				-- upvalues: List1 (upval), List (upval)
				if List1.length == 0 then
					table.insert(List, Callback)
				else
					Callback((table.remove(List1, 1)))
				end
			end)
		end
		
		local SubscribeResult = p1:subscribe({
			next = function(_, p2)
				-- upvalues: pushValue (copy)
				pushValue(p2)
			end,
			error = function(_, p2)
				-- upvalues: pushError (copy)
				pushError(p2)
			end,
			complete = function(_)
				-- upvalues: pushDone (copy)
				pushDone()
			end
		})
		
		local function emptyQueue()
			-- upvalues: Boolean (upval), Flag (ref), SubscribeResult (copy), List (copy), List1 (copy)
			if Boolean.toJSBoolean(Flag) then
				Flag = false
				SubscribeResult:unsubscribe()
				
				for _, Value in List do
					Value({ value = nil, done = true })
				end
				List.length = 0
				List1.length = 0
			end
		end
		
		return {
			next = function(p2)
				-- upvalues: Boolean (upval), Flag (ref), List1 (copy), List (copy)
				return if Boolean.toJSBoolean(Flag) then Promise.new(function(Callback: (any) -> ())
					-- upvalues: List1 (upval), List (upval)
					if List1.length == 0 then
						table.insert(List, Callback)
					else
						Callback((table.remove(List1, 1)))
					end
				end) else p2["return"]()
			end,
			["return"] = function(_)
				-- upvalues: emptyQueue (copy)
				emptyQueue()
				
				return Promise.resolve({ value = nil, done = true })
			end,
			throw = function(_, p2)
				-- upvalues: emptyQueue (copy)
				emptyQueue()
				
				return Promise.reject(p2)
			end,
			[tostring(Symbol.asyncIterator)] = function(p2)
				return p2
			end
		}
	end
}