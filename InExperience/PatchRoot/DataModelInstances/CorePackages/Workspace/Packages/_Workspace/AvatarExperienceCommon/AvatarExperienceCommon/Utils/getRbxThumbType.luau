-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Constants = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.UserLib).Utils.Constants

return function(p1)
	-- upvalues: Constants (copy)
	return if p1 == "Bundle" then Constants.RbxthumbTypes.BundleThumbnail elseif p1 == "Asset" then Constants.RbxthumbTypes.Asset else nil
end