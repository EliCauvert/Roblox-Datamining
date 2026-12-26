-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local ReactModule = require(Parent.React)
local GiftIconButtonView = require(Parent.Gifting).Components.GiftIconButtonView

return function(p1)
	-- upvalues: ReactModule (copy), GiftIconButtonView (copy)
	if p1.isVisible then
		return ReactModule.createElement(GiftIconButtonView, p1.buttonProps)
	else
		return nil
	end
end