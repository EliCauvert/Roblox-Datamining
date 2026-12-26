-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local NoneModule = require(Parent.None)
local _ = require(Parent1.ES7Types)

return function(NoneModules, List, List1, List2, ...)
	-- upvalues: NoneModule (copy)
	if List ~= nil and typeof(List) == "table" then
		for i, Value in pairs(List) do
			if Value == NoneModule then
				NoneModules[i] = nil
			else
				NoneModules[i] = Value
			end
		end
	end
	if List1 ~= nil and typeof(List1) == "table" then
		for i, Value in pairs(List1) do
			if Value == NoneModule then
				NoneModules[i] = nil
			else
				NoneModules[i] = Value
			end
		end
	end
	if List2 ~= nil and typeof(List2) == "table" then
		for i1, Value in pairs(List2) do
			if Value == NoneModule then
				NoneModules[i1] = nil
			else
				NoneModules[i1] = Value
			end
		end
	end
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected ~= nil and typeof(Selected) == "table" then
			for i2, Value in pairs(Selected) do
				if Value == NoneModule then
					NoneModules[i2] = nil
				else
					NoneModules[i2] = Value
				end
			end
		end
	end
	return NoneModules
end