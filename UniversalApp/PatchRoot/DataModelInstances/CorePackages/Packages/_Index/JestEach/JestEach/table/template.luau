local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Callback1 = nil
local Callback = nil
local _ = require(Parent.JestTypes)
local _ = require(script.Parent.interpolation)
local InterpolateVariablesFunction = require(script.Parent.interpolation).interpolateVariables
local TemplateModule = {
	default = function(p1, p2, p3)
		-- upvalues: Callback1 (ref), Callback (ref), Array (copy), Object (copy), InterpolateVariablesFunction (copy)
		return Array.map(Callback(Callback1(p3, p2), p2), function(p4, p5)
			-- upvalues: Object (upval), InterpolateVariablesFunction (upval), p1 (copy)
			return {
				arguments = { Object.assign({}, p4) },
				title = InterpolateVariablesFunction(p1, p4, p5)
			}
		end)
	end
}

Callback1 = function(p1, _)
	return p1
end

Callback = function(p1, p2)
	-- upvalues: Array (copy), Object (copy)
	return Array.map(p1, function(p3)
		-- upvalues: Array (upval), Object (upval), p2 (copy)
		return Array.reduce(p3, function(p4, p5, p6)
			-- upvalues: Object (upval), p2 (upval)
			return Object.assign(p4, { [p2[p6]] = p5 })
		end, {})
	end)
end

return TemplateModule