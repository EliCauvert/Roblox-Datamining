-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserLibModule = require(script:FindFirstAncestor("BulkPurchaseApp").Parent.UserLib)
local GetRbxthumbWithTypeSizeAndOptionsFunction = UserLibModule.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLibModule.Utils.Constants

local function getRbxThumbType(p1) --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Constants (copy)
	return if p1 == "AvatarBundle" then Constants.RbxthumbTypes.BundleThumbnail else Constants.RbxthumbTypes.Asset
end

return function(p1, p2)
	-- upvalues: GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy), getRbxThumbType (copy)
	return GetRbxthumbWithTypeSizeAndOptionsFunction(p1, getRbxThumbType(p2), 150)
end