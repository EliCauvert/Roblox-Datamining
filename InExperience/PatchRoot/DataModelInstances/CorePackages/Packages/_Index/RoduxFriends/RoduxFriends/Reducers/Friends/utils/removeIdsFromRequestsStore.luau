-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local LlamaModule = require(script:FindFirstAncestor("RoduxFriends").Parent.llama)

return function(p1, List)
	-- upvalues: LlamaModule (copy)
	local Nones = {}
	
	for _, Value in pairs(List) do
		Nones[Value] = LlamaModule.None
	end
	return LlamaModule.Dictionary.join(p1, Nones)
end