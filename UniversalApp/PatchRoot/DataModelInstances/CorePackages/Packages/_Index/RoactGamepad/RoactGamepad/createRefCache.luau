-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RoactModule = require(script.Parent.Parent.Roact)

return function()
	-- upvalues: RoactModule (copy)
	local Refs = {}
	setmetatable(Refs, {
		__index = function(_, Key)
			-- upvalues: RoactModule (upval), Refs (copy)
			local Ref = RoactModule.createRef()
			Refs[Key] = Ref
			
			return Ref
		end,
		__tostring = function(List): string
			local Message = "{"
			
			for i, Value in pairs(List) do
				Message = ("%s\n\t%s -> %s"):format(Message, tostring(i), (tostring(Value)))
			end
			return Message .. "\n}"
		end
	})
	
	return Refs
end