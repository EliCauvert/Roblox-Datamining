-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").Types)

return function(p1, p2): boolean
	if p2 then
		local Translation = p1.translation
		
		return Translation ~= nil and (Translation ~= "" and Translation ~= p1.content)
	else
		return false
	end
end