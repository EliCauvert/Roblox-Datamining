-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("AppChat").Hooks.useProfileNames)

return function(p1, p2)
	if p1 == nil or p2 == nil then
		return nil
	else
		local NamesByUserIdEntry = p1.namesByUserId[tostring(p2)]
		
		return if NamesByUserIdEntry then NamesByUserIdEntry.combinedName else nil
	end
end