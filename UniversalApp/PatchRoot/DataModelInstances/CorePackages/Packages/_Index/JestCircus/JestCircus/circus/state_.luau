local _ = require(script.Parent.Parent.Parent.JestTypes)
local STATESYM = require(script.Parent.types).STATE_SYM

return {
	ROOT_DESCRIBE_BLOCK_NAME = "ROOT_DESCRIBE_BLOCK",
	getState = function()
		-- upvalues: STATESYM (copy)
		return _G[STATESYM]
	end
}