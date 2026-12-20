local Parent = script.Parent
local IsArrayModule = require(Parent.isArray)
local _ = require(Parent.Parent.types)

return function(List, ...): number
	-- upvalues: IsArrayModule (copy)
	if _G.__DEV__ and not IsArrayModule(List) then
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