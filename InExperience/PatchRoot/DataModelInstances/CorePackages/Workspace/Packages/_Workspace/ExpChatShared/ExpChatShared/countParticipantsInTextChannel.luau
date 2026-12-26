-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local List = require(script:FindFirstAncestor("ExpChatShared").Parent.llama).List

return function(Object)
	-- upvalues: List (copy)
	return List.count(Object:GetChildren(), function(TextSource)
		return TextSource:IsA("TextSource")
	end)
end