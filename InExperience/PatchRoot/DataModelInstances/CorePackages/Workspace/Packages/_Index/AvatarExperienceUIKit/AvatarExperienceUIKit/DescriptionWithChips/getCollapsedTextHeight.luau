-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceUIKit").Parent.Foundation)

return function(p1, p2: number)
	local BodyLarge = p1.Typography.BodyLarge
	
	return BodyLarge.FontSize + (p2 - 1) * BodyLarge.FontSize * BodyLarge.LineHeight
end