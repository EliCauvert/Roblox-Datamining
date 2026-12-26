-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Dev = _G.__DEV__
local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local IsArrayModule = require(Parent.isArray)
local _ = require(Parent1.ES7Types)

return function(List, ...): number
	-- upvalues: Dev (copy), IsArrayModule (copy)
	if Dev and not IsArrayModule(List) then
		error(string.format("Array.unshift called on non-array %s", (typeof(List))))
	end
	local Selected: number = select("#", ...)
	
	if Selected > 0 then
		for i = Selected, 1, -1 do
			table.insert(List, 1, (select(i, ...)))
		end
	end
	return #List
end