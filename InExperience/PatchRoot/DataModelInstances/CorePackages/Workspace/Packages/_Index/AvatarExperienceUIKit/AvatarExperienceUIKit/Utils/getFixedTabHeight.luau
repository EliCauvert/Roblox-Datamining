-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local _ = require(Parent.Foundation)
local FFlagAXCategoryTabFullRowTapArea = require(Parent.AvatarExperienceFlags).FFlagAXCategoryTabFullRowTapArea

return function(p1)
	-- upvalues: FFlagAXCategoryTabFullRowTapArea (copy)
	return if FFlagAXCategoryTabFullRowTapArea then p1.Size.Size_1000 else p1.Size.Size_800
end