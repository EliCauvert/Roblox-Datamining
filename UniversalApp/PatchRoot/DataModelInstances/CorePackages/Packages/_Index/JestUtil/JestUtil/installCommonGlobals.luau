return function()
	local Parent = script.Parent.Parent
	local LuauPolyfillModule = require(Parent.LuauPolyfill)
	local Array = LuauPolyfillModule.Array
	local Object = LuauPolyfillModule.Object
	local String = LuauPolyfillModule.String
	local SymbolModule = require(Parent.Symbol)
	local PromiseModule = require(Parent.Promise)
	local _ = require(Parent.JestTypes)
	local DefaultFunction = require(script.Parent.createProcessObject).default
	local DefaultFunction1 = require(script.Parent.deepCyclicCopy).default
	local FilterResult = Array.filter(Object.keys(_G), function(p1)
		-- upvalues: String (copy)
		return typeof(p1) == "string" and String.startsWith(p1, "DTRACE")
	end)
	
	return {
		default = function(p1, p2)
			-- upvalues: DefaultFunction (copy), Object (copy), SymbolModule (copy), PromiseModule (copy), Array (copy), FilterResult (copy), DefaultFunction1 (copy)
			p1.process = DefaultFunction()
			Object.assign(p1, {
				[SymbolModule.for_("jest-native-promise")] = PromiseModule,
				[SymbolModule.for_("jest-native-now")] = DateTime.now,
				["jest-symbol-do-not-touch"] = SymbolModule
			})
			Array.forEach(FilterResult, function(Key)
				-- upvalues: p1 (copy), p1 (copy)
				p1[Key] = function(_, ...)
					-- upvalues: Key (copy), p1 (upval)
					return _G[Key](p1, table.unpack({ ... }))
				end
			end)
			
			return Object.assign(p1, DefaultFunction1(p2))
		end
	}
end