-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local ConstantsModule = require(script.Parent.Constants)
local _ = require(Parent.UnifiedEventEnums)

return function(Home)
	-- upvalues: ConstantsModule (copy), UnifiedLoggingSurface (copy)
	return if Home == ConstantsModule.ShopPageType.Home then UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_HOME elseif Home == ConstantsModule.ShopPageType.Search then UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_SEARCH else UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_DETAILS
end