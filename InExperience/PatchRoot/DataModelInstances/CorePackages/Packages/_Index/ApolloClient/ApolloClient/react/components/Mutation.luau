-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent
local Boolean = require(Parent.Parent.LuauPolyfill).Boolean
local _ = require(Parent.core)
local _ = require(script.Parent.types)
local UseMutationFunction = require(script.Parent.Parent.hooks).useMutation

return {
	Mutation = function(p1)
		-- upvalues: UseMutationFunction (copy), Boolean (copy)
		local Unpacked, Unpacked2 = table.unpack(UseMutationFunction(p1.mutation, p1), 1, 2)
		
		if Boolean.toJSBoolean(p1.children) then
			return p1.children(Unpacked, Unpacked2)
		else
			return nil
		end
	end
}