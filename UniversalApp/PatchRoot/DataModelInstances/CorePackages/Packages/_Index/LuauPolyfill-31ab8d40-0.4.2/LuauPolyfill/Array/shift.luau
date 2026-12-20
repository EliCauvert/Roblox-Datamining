local Parent = script.Parent
local IsArrayModule = require(Parent.isArray)
local _ = require(Parent.Parent.types)

return function(List)
	-- upvalues: IsArrayModule (copy)
	if _G.__DEV__ and not IsArrayModule(List) then
		error(string.format("Array.shift called on non-array %s", (typeof(List))))
	end
	return if #List > 0 then table.remove(List, 1) else nil
end