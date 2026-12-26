-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local NoneModule = require(Parent.None)
local ForEachArgsModule = require(Parent.forEachArgs)
local ForEachModule = require(Parent.forEach)
local InsertFunction = table.insert

return function(p1, ...)
	-- upvalues: ForEachArgsModule (copy), NoneModule (copy), ForEachModule (copy), InsertFunction (copy)
	ForEachArgsModule(function(NoneModule1)
		-- upvalues: NoneModule (upval), ForEachModule (upval), p1 (copy), InsertFunction (upval)
		if NoneModule1 ~= NoneModule and NoneModule1 ~= nil then
			ForEachModule(NoneModule1, function(p2)
				-- upvalues: p1 (upval), InsertFunction (upval)
				InsertFunction(p1, p2)
			end)
		end
	end, ...)
	
	return p1
end