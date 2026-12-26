-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Boolean = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Boolean
local _ = require(script.Parent.Parent.core.types)
local GetOperationNameFunction = require(script.Parent.Parent.Parent.utilities).getOperationName

return {
	transformOperation = function(p1)
		-- upvalues: Boolean (copy), GetOperationNameFunction (copy)
		local Data = {
			variables = Boolean.toJSBoolean(p1.variables) and p1.variables or {},
			extensions = Boolean.toJSBoolean(p1.extensions) and p1.extensions or {},
			operationName = p1.operationName,
			query = p1.query
		}
		
		if not Boolean.toJSBoolean(Data.operationName) then
			if typeof(Data.query) ~= "string" then
				Data.operationName = Boolean.toJSBoolean(GetOperationNameFunction(Data.query)) and GetOperationNameFunction(Data.query) or nil
				
				return Data
			end
			Data.operationName = ""
		end
		return Data
	end
}