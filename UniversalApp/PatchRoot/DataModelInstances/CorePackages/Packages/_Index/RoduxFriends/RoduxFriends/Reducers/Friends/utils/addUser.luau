-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LlamaModule = require(script:FindFirstAncestor("RoduxFriends").Parent.llama)

return function(p1, p2)
	-- upvalues: LlamaModule (copy)
	if not p1 then
		return { p2 }
	elseif LlamaModule.List.find(p1, p2) then
		return p1
	else
		return LlamaModule.List.join(p1, { p2 })
	end
end