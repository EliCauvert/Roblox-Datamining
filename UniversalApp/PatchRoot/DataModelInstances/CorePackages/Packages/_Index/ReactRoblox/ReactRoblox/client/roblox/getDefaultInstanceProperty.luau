-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Nil = require(script.Parent.Parent.Parent.Parent.Shared).Symbol.named("Nil")
local T = {}

local function tryPropertyName(p1, p2)
	return p1[p2]
end

return function(Key, Key1)
	-- upvalues: T (copy), Nil (copy), tryPropertyName (copy)
	local Entry = T[Key]
	
	if Entry then
		local Entry1 = Entry[Key1]
		
		if Entry1 == Nil then
			return true, nil
		end
		if Entry1 ~= nil then
			return true, Entry1
		end
	else
		Entry = {}
		T[Key] = Entry
	end
	local NewInstance = Instance.new(Key)
	local Success, Result = pcall(tryPropertyName, NewInstance, Key1)
	NewInstance:Destroy()
	
	if Success then
		if Result == nil then
			Entry[Key1] = Nil
			
			return Success, Result
		end
		Entry[Key1] = Result
	end
	return Success, Result
end