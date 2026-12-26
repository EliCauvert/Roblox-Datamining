-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Parent.language.ast)
local Kind = require(script.Parent.Parent.language.kinds).Kind

return {
	getOperationAST = function(p1, p2)
		-- upvalues: Kind (copy)
		local v1 = nil
		
		for _, Definition in pairs(p1.definitions) do
			if Definition.kind == Kind.OPERATION_DEFINITION then
				if p2 == nil then
					if v1 then
						return nil
					end
					v1 = Definition
				elseif Definition.name and Definition.name.value == p2 then
					return Definition
				end
			end
		end
		return v1
	end
}