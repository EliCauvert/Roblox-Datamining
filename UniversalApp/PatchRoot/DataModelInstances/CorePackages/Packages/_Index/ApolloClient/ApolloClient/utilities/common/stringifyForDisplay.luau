-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local String = LuauPolyfillModule.String
local HttpService = game:GetService("HttpService")
local MakeUniqueIdFunction = require(script.Parent.makeUniqueId).makeUniqueId

function replaceUndefined(p1, p2)
	-- upvalues: Array (copy)
	if not Array.isArray(p1) then
		return p1
	end
	local List = {}
	
	for i = 1, #p1 do
		if p1[i] == nil then
			table.insert(List, p2)
		else
			table.insert(List, p1[i])
		end
	end
	return List
end

return {
	stringifyForDisplay = function(p3)
		-- upvalues: MakeUniqueIdFunction (copy), Array (copy), String (copy), HttpService (copy)
		local StringifyForDisplay = MakeUniqueIdFunction("stringifyForDisplay")
		
		return Array.join(String.split(HttpService:JSONEncode(replaceUndefined(p3, StringifyForDisplay)), HttpService:JSONEncode(StringifyForDisplay)), "<undefined>")
	end
}