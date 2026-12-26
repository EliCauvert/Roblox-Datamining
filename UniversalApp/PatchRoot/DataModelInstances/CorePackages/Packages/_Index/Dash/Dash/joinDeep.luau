-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local NoneModule = require(Parent.None)
local _ = require(Parent.Types)
local ForEachModule = require(Parent.forEach)

local function joinDeep(Tbl, NoneModule1)
	-- upvalues: ForEachModule (copy), joinDeep (copy), NoneModule (copy)
	local Copy = table.clone(Tbl)
	ForEachModule(NoneModule1, function(NoneModule1, Key)
		-- upvalues: Tbl (copy), Copy (copy), joinDeep (upval), NoneModule (upval)
		if typeof(Tbl[Key]) == "table" and typeof(NoneModule1) == "table" then
			Copy[Key] = joinDeep(Tbl[Key], NoneModule1)
			
			return
		end
		if NoneModule1 == NoneModule then
			Copy[Key] = nil
		else
			Copy[Key] = NoneModule1
		end
	end)
	
	return Copy
end

return joinDeep