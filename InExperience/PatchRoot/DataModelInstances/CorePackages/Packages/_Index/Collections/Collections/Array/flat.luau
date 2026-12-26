-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Dev = _G.__DEV__
local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local IsArrayModule = require(Parent.isArray)
local _ = require(Parent1.ES7Types)

local function flat(List, p1)
	-- upvalues: Dev (copy), IsArrayModule (copy), flat (copy)
	if Dev then
		if typeof(List) ~= "table" then
			error(string.format("Array.flat called on %s", (typeof(List))))
		end
		if p1 ~= nil and typeof(p1) ~= "number" then
			error("depth is not a number or nil")
		end
	end
	local p2 = p1 or 1
	local List1 = {}
	
	for _, Value in List do
		if not IsArrayModule(Value) then
			table.insert(List1, Value)
			continue
		end
		for _, Value1 in if p2 > 1 then flat(Value, p2 - 1) else Value do
			table.insert(List1, Value1)
		end
	end
	return List1
end

return flat