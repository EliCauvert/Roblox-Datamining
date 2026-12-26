-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagAppChatGetDeepValuePreserveFalseModule = require(script:FindFirstAncestor("AppChat").Flags.FFlagAppChatGetDeepValuePreserveFalse)
local GetDeepValue2Module = require(script.Parent.getDeepValue2)

return if FFlagAppChatGetDeepValuePreserveFalseModule then GetDeepValue2Module else function(p1, Text: string)
	local v1 = p1
	
	for _, Value in ipairs(Text:split(".")) do
		if not v1[Value] then
			return nil
		end
		v1 = v1[Value]
	end
	return v1
end