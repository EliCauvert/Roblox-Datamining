-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.Parent.LuauPolyfill).Array
local IsObjectLikeFunction = require(Parent.jsutils.isObjectLike).isObjectLike

local function toJSONDeep(List)
	-- upvalues: IsObjectLikeFunction (copy), Array (copy), toJSONDeep (copy)
	if not IsObjectLikeFunction(List) then
		return List
	end
	if type(List.toJSON) == "function" then
		return List:toJSON()
	end
	if Array.isArray(List) then
		return Array.map(List, toJSONDeep)
	end
	local T = {}
	
	for i, Value in pairs(List) do
		T[i] = toJSONDeep(Value)
	end
	return T
end

return { toJSONDeep = toJSONDeep }