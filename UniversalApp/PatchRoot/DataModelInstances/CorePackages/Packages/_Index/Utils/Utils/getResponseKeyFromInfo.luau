-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.GraphQL)

return {
	getResponseKeyFromInfo = function(p1)
		return if p1.fieldNodes[1] and p1.fieldNodes[1].alias ~= nil then p1.fieldNodes[1].alias.value else p1.fieldName
	end
}