-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceGifting").Parent
local ReactModule = require(Parent.React)
local RecipientPickerView = require(Parent.Gifting).Components.RecipientPickerView

return function(p1)
	-- upvalues: ReactModule (copy), RecipientPickerView (copy)
	if p1.isVisible then
		return ReactModule.createElement(RecipientPickerView, p1.pickerProps)
	else
		return nil
	end
end