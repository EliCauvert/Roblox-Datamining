local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local String = LuauPolyfillModule.String
local GetConfigFunction = require(script.Parent.config).getConfig

return {
	getNodeTestId = function(p1)
		-- upvalues: Array (copy), String (copy), GetConfigFunction (copy)
		local Tags = game:GetService("CollectionService"):GetTags(p1)
		
		if #Tags == 0 then
			return nil
		end
		local FilterResult = Array.filter(Tags, function(p2)
			-- upvalues: String (upval), GetConfigFunction (upval)
			return String.startsWith(p2, GetConfigFunction().testIdAttribute)
		end)
		
		if #FilterResult == 0 then
			return nil
		end
		if #FilterResult > 1 then
			error("Instance has multiple TestId tags set")
		end
		return String.split(FilterResult[1], GetConfigFunction().testIdAttribute .. "=")[2]
	end
}