-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Types)

return function(Callback1, Callback)
	local T = {}
	
	return function(...)
		-- upvalues: Callback (copy), T (copy), Callback1 (copy)
		local List = { ... }
		local CallbackResult = if Callback then Callback(...) else table.concat(List, "|")
		
		if T[CallbackResult] == nil then
			T[CallbackResult] = Callback1(...)
		end
		return T[CallbackResult]
	end
end