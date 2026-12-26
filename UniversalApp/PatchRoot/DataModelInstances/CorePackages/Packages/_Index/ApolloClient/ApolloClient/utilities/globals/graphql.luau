-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local IsTypeFunction = require(script.Parent.Parent.Parent.Parent.GraphQL).isType

return {
	removeTemporaryGlobals = function()
		-- upvalues: IsTypeFunction (copy)
		IsTypeFunction(nil)
		
		local function remove() end
		
		return remove()
	end
}