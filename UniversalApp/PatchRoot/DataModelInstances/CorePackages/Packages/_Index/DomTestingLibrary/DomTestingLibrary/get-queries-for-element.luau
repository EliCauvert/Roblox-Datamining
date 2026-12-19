local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local QueriesModule = require(script.Parent.queries)

return {
	getQueriesForElement = function(p1, p2, p3)
		-- upvalues: QueriesModule (copy), Array (copy), Object (copy)
		local QueriesModule1 = if p2 == nil then QueriesModule else p2
		
		return (Array.reduce(Object.keys(QueriesModule1), function(p4, Key)
			-- upvalues: QueriesModule1 (copy), p1 (copy)
			local QueriesModuleEntry = QueriesModule1[Key]
			
			p4[Key] = function(...)
				-- upvalues: QueriesModuleEntry (copy), p1 (upval)
				return QueriesModuleEntry(p1, ...)
			end
			
			return p4
		end, if p3 == nil then {} else p3))
	end
}