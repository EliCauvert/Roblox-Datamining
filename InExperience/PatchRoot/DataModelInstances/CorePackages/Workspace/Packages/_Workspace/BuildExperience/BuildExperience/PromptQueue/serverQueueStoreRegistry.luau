-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)

local function createServerQueueStoreRegistry()
	local T = {}
	
	local function keyOf(p1, p2): string --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
		return `{p1}:{p2}`
	end
	
	return {
		acquire = function(p1, p2, Callback)
			-- upvalues: T (copy), keyOf (copy)
			local KeyOfResult: string = keyOf(p1, p2)
			local Entry = T[KeyOfResult]
			
			if Entry == nil then
				local CallbackResult, CallbackResult2 = Callback()
				local Data = {
					holders = 1,
					key = KeyOfResult,
					store = CallbackResult,
					extra = CallbackResult2
				}
				T[KeyOfResult] = Data
				
				return Data
			else
				Entry.holders += 1
				
				return Entry
			end
		end,
		release = function(p1)
			-- upvalues: T (copy)
			p1.holders -= 1
			
			if p1.holders <= 0 and T[p1.key] == p1 then
				T[p1.key] = nil
				p1.store.destroy()
			end
		end,
		peek = function(p1, p2)
			-- upvalues: T (copy), keyOf (copy)
			return T[keyOf(p1, p2)]
		end,
		size = function(): number
			-- upvalues: T (copy)
			local Count = 0
			
			for _ in T do
				Count += 1
			end
			return Count
		end
	}
end

return {
	createServerQueueStoreRegistry = createServerQueueStoreRegistry,
	default = createServerQueueStoreRegistry()
}