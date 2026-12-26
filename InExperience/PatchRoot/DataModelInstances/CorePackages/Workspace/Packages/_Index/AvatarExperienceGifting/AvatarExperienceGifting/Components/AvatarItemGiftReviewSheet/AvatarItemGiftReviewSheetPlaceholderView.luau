-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local ReactModule = require(Parent.React)
local GiftSheetLayoutView = require(Parent.Gifting).Components.GiftSheetLayoutView

return function(p1)
	-- upvalues: ReactModule (copy), GiftSheetLayoutView (copy)
	if p1.isVisible then
		return ReactModule.createElement(GiftSheetLayoutView, {
			isOpen = true,
			titleText = "Purchase prompt",
			content = nil,
			onBack = p1.onBack,
			onClose = p1.onClose
		})
	else
		return nil
	end
end