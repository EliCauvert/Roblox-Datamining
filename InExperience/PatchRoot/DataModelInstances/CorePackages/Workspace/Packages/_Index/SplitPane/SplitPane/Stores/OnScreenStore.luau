-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SignalsModule = require(script:FindFirstAncestor("SplitPane").Parent.Signals)
local Tbl = {}

local function getOrCreateEntry(Key) --[[ Line: 22 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Tbl (copy), SignalsModule (copy)
	local Entry = Tbl[Key]
	
	if Entry == nil then
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		Entry = { get = Signal, set = Signal2 }
		Tbl[Key] = Entry
	end
	return Entry
end

return {
	setRouteOnScreen = function(p1, p2)
		-- upvalues: Tbl (copy), SignalsModule (copy), getOrCreateEntry (copy)
		getOrCreateEntry(p1).set(p2)
	end,
	getRouteOnScreen = function(p1, p2)
		-- upvalues: Tbl (copy), SignalsModule (copy), getOrCreateEntry (copy)
		return getOrCreateEntry(p2).get(p1)
	end,
	_resetForTest = function()
		-- upvalues: Tbl (copy)
		table.clear(Tbl)
	end
}