-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Slot = require(script.Parent.slot).Slot
local BindFunction = Slot.bind
local NoContext = Slot.noContext
local SetTimeoutFunction = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).setTimeout

return {
	Slot = Slot,
	bind = BindFunction,
	noContext = NoContext,
	setTimeout = function(p1, p2)
		-- upvalues: SetTimeoutFunction (copy), BindFunction (copy)
		return SetTimeoutFunction(BindFunction(p1), p2)
	end
}