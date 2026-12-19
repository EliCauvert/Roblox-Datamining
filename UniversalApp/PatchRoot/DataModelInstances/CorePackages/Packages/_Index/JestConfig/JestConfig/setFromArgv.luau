local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local _ = require(Parent.JestTypes)
local IsJSONStringFunction = require(script.Parent.utils).isJSONString
local JSON = require(Parent.RobloxShared).nodeUtils.JSON
local list = {
	"_",
	"$0",
	"h",
	"help",
	"config"
}

return {
	default = function(p1, p2)
		-- upvalues: Array (copy), Object (copy), list (copy), IsJSONStringFunction (copy), JSON (copy)
		return Object.assign({}, p1, if IsJSONStringFunction(p2.config) then JSON.parse(p2.config) else nil, (Array.reduce(Array.filter(Object.keys(p2), function(p3): boolean
			-- upvalues: p2 (copy), Array (upval), list (upval)
			return p2[p3] ~= nil and Array.indexOf(list, p3) == -1
		end), function(ParseResults, Key)
			-- upvalues: p2 (copy), IsJSONStringFunction (upval), JSON (upval)
			if Key == "json" then
				ParseResults.useStderr = p2[Key]
				
				return ParseResults
			end
			if Key == "config" then
				return ParseResults
			end
			if Key == "globals" then
				local v1 = p2[Key]
				
				if IsJSONStringFunction(v1) then
					ParseResults[Key] = JSON.parse(v1)
					
					return ParseResults
				end
			else
				ParseResults[Key] = p2[Key]
			end
			return ParseResults
		end, {})))
	end
}