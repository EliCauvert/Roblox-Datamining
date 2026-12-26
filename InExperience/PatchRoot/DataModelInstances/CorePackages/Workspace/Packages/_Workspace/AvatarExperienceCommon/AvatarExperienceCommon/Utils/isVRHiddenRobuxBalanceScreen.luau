-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Map = {
	[require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.AvatarExperienceNavigation).Enums.AvatarScreen.BackgroundGeneration] = true
}

return function(p1): boolean
	-- upvalues: Map (copy)
	return p1 ~= nil and Map[p1] == true
end