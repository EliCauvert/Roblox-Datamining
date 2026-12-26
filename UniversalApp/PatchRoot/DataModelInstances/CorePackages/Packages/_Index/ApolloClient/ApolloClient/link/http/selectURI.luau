-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Boolean = require(script.Parent.Parent.Parent.Parent.LuauPolyfill).Boolean
local _ = require(script.Parent.Parent.core.types)

return {
	selectURI = function(p1, Callback)
		-- upvalues: Boolean (copy)
		local Uri = p1:getContext().uri
		
		if Boolean.toJSBoolean(Uri) then
			return Uri
		elseif typeof(Callback) == "function" then
			return Callback(p1)
		else
			return Boolean.toJSBoolean(Callback) and Callback or "/graphql"
		end
	end
}