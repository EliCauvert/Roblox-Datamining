-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Symbol = require(script.Parent.Parent.LuauPolyfill).Symbol

return {
	isAsyncIterable = function(p1): boolean
		-- upvalues: Symbol (copy)
		local AsyncIterator = Symbol.asyncIterator
		
		return typeof(p1) == "table" and (p1 ~= nil and (AsyncIterator and (p1[AsyncIterator] and typeof(p1[AsyncIterator]) == "function")))
	end
}