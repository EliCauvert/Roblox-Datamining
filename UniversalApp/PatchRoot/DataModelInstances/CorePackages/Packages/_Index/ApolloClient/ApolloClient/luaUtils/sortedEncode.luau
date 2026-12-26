-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local HttpService = game:GetService("HttpService")

function sortedEncode(Input)
	-- upvalues: Array (copy), Object (copy), HttpService (copy)
	if Array.isArray(Input) or typeof(Input) ~= "table" then
		return HttpService:JSONEncode(Input)
	else
		return "{" .. Array.join(Array.map(Array.sort(Object.keys(Input)), function(Input1): string
			-- upvalues: HttpService (upval), Input (copy)
			return HttpService:JSONEncode(Input1) .. ":" .. sortedEncode(Input[Input1])
		end), ",") .. "}"
	end
end

return { sortedEncode = sortedEncode }