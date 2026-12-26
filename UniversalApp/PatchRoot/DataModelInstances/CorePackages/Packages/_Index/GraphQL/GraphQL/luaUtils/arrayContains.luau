-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DeepEqualModule = require(script.Parent.deepEqual)
local DeepContainsModule = require(script.Parent.deepContains)

return function(List, p1, p2): boolean
	-- upvalues: DeepContainsModule (copy), DeepEqualModule (copy)
	for _, Value in ipairs(List) do
		if p2 then
			if DeepContainsModule(Value, p1) then
				return true
			end
		elseif DeepEqualModule(Value, p1) then
			return true
		end
	end
	return false
end