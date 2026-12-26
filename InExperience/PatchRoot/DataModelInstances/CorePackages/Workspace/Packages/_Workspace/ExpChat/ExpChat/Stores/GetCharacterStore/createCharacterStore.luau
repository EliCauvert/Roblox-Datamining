-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("ExpChat").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	
	local function getKey(p1): string --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
		return (tostring(p1))
	end
	
	return {
		getCharacters = Signal,
		handleCharacterAdded = function(p1, p2)
			-- upvalues: Signal2 (copy), getKey (copy)
			local Key: string = getKey(p1)
			Signal2(function(Tbl)
				-- upvalues: Key (copy), p2 (copy)
				local Copy = table.clone(Tbl)
				Copy[Key] = p2
				
				return Copy
			end)
		end,
		handlePlayerRemoved = function(p1)
			-- upvalues: Signal2 (copy), getKey (copy)
			local Key: string = getKey(p1)
			Signal2(function(Tbl)
				-- upvalues: Key (copy)
				local Copy = table.clone(Tbl)
				Copy[Key] = nil
				
				return Copy
			end)
		end
	}
end