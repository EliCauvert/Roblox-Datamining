-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GetRbxthumbWithTypeSizeAndOptionsModule = require(script.Parent.getRbxthumbWithTypeSizeAndOptions)
local ConstantsModule = require(script.Parent.Constants)

return function(p1, p2)
	-- upvalues: GetRbxthumbWithTypeSizeAndOptionsModule (copy), ConstantsModule (copy)
	return GetRbxthumbWithTypeSizeAndOptionsModule(p1, ConstantsModule.RbxthumbTypes.AvatarHeadShot, 150, nil, nil, p2)
end