-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Dev = _G.__DEV__
local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local IsArrayModule = require(Parent.isArray)
local _ = require(Parent1.ES7Types)

return function(Tbl, ...)
	-- upvalues: IsArrayModule (copy), Dev (copy)
	local A = 0
	local Copy = nil
	local CountTbl = nil
	
	if IsArrayModule(Tbl) then
		Copy = table.clone(Tbl)
		CountTbl = #Tbl
	else
		CountTbl = A + 1
		Copy = { [CountTbl] = Tbl }
	end
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		local ValueType = typeof(Selected)
		
		if Selected ~= nil then
			if ValueType == "table" then
				if Dev and not IsArrayModule(Selected) then
					error("Array.concat(...) only works with array-like tables but it received an object-like table.\nYou can avoid this error by wrapping the object-like table into an array. Example: `concat({1, 2}, {a = true})` should be `concat({1, 2}, { {a = true} }`")
				end
				for i1 = 1, #Selected do
					CountTbl += 1
					Copy[CountTbl] = Selected[i1]
				end
			else
				CountTbl += 1
				Copy[CountTbl] = Selected
			end
		end
	end
	return Copy
end