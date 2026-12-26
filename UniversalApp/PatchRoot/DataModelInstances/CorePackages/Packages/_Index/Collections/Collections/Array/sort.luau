-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local NoneModule = require(Parent.Object.None)
local _ = require(Parent1.ES7Types)

local function v4(p1, p2): boolean
	return type(p1) .. tostring(p1) < type(p2) .. tostring(p2)
end

return function(List, Callback)
	-- upvalues: v4 (copy), NoneModule (copy)
	local v1: (any, any) -> boolean = v4
	
	if Callback ~= nil and Callback ~= NoneModule then
		if typeof(Callback) ~= "function" then
			error("invalid argument to Array.sort: compareFunction must be a function")
		end
		v1 = function(A, B): boolean
			-- upvalues: Callback (copy)
			local CallbackResult: number = Callback(A, B)
			
			if typeof(CallbackResult) ~= "number" then
				error(("invalid result from compare function, expected number but got %s"):format((typeof(CallbackResult))))
			end
			return CallbackResult < 0
		end
	end
	table.sort(List, v1)
	
	return List
end