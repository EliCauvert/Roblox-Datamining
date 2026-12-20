local Parent = script.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local _ = require(Parent.JestTypes)
local DefaultFunction2 = require(script.Parent.getNoTestFound).default
local DefaultFunction = require(script.Parent.getNoTestFoundPassWithNoTests).default
local DefaultFunction1 = require(script.Parent.getNoTestFoundVerbose).default
local _ = require(script.Parent.types)

return {
	default = function(p1, p2)
		-- upvalues: Boolean (copy), DefaultFunction (copy), DefaultFunction1 (copy), DefaultFunction2 (copy)
		local JSBoolean = Boolean.toJSBoolean(p2.passWithNoTests)
		
		if Boolean.toJSBoolean(p2.passWithNoTests) then
			return { exitWith0 = JSBoolean, message = DefaultFunction() }
		else
			local config = {
				exitWith0 = JSBoolean,
				message = if ToJSBooleanFunction(v6) then DefaultFunction1(p1, p2, JSBoolean) else DefaultFunction2(p1, p2, JSBoolean)
			}
			local ToJSBooleanFunction = Boolean.toJSBoolean
			local v1 = #p1 == 1 or p2.verbose
			
			return config
		end
	end
}