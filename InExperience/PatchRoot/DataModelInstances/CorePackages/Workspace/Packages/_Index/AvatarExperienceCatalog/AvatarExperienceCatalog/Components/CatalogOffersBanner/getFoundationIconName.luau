-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IconName = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.Foundation).Enums.IconName

return function(p1)
	-- upvalues: IconName (copy)
	if p1 then
		local IconNameEntry = IconName[p1]
		
		if IconNameEntry then
			return IconNameEntry
		end
	end
	return nil
end