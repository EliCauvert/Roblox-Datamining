-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetUserProfileFromIdModule = require(script.Parent.getUserProfileFromId)

return function(p1, p2)
	-- upvalues: GetUserProfileFromIdModule (copy)
	local UserProfileFromIdModule = GetUserProfileFromIdModule(p1, p2)
	
	return if UserProfileFromIdModule.names then UserProfileFromIdModule.names.inExperienceCombinedName else nil
end