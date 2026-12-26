-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.ReactInternalTypes)
local GetStackByFiberInDevAndProdFunction = require(script.Parent.ReactFiberComponentStack).getStackByFiberInDevAndProd

return {
	createCapturedValue = function(Value, Source)
		-- upvalues: GetStackByFiberInDevAndProdFunction (copy)
		return {
			value = Value,
			source = Source,
			stack = GetStackByFiberInDevAndProdFunction(Source)
		}
	end
}