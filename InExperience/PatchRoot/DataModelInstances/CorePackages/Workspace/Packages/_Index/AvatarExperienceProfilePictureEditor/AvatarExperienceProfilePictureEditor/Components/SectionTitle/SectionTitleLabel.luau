-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local IconSize = FoundationModule.Enums.IconSize

return function(p1)
	-- upvalues: ReactModule (copy), Text (copy), Icon (copy), IconSize (copy), View (copy)
	local Data = {
		Title = ReactModule.createElement(Text, {
			tag = "auto-xy text-heading-small content-emphasis",
			Text = p1.title,
			LayoutOrder = if p1.leadingIconName then 2 else 1
		})
	}
	
	if p1.leadingIconName then
		Data.LeadingIcon = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = p1.leadingIconName,
			size = IconSize.Medium
		})
	end
	return ReactModule.createElement(View, {
		tag = if p1.leadingIconName then "row align-y-center gap-xsmall auto-xy" else "auto-xy",
		LayoutOrder = p1.layoutOrder
	}, Data)
end