-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Dev = _G.__DEV__
local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local IsArrayModule = require(Parent.isArray)
local _ = require(Parent1.ES7Types)

return function(List)
	-- upvalues: Dev (copy), IsArrayModule (copy)
	if Dev and not IsArrayModule(List) then
		error(string.format("Array.shift called on non-array %s", (typeof(List))))
	end
	if #List > 0 then
		return table.remove(List, 1)
	else
		return nil
	end
end