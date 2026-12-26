-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function createSduiContentReactionVerticalRegistry()
	local Tbl = {}
	
	return {
		getVertical = function(p1)
			-- upvalues: Tbl (copy)
			return Tbl[p1]
		end,
		registerVertical = function(Key, p1)
			-- upvalues: Tbl (copy)
			Tbl[Key] = p1
		end,
		debug_clear = function()
			-- upvalues: Tbl (copy)
			table.clear(Tbl)
		end
	}
end

local v1 = nil

return function()
	-- upvalues: v1 (ref), createSduiContentReactionVerticalRegistry (copy)
	if v1 == nil then
		v1 = createSduiContentReactionVerticalRegistry()
	end
	return v1
end