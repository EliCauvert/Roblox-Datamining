-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Foundation)
local SectionTitleModule = require(script.Parent.SectionTitle)
local SectionTitleWithActionModule = require(script.Parent.SectionTitleWithAction)

return function(p1)
	-- upvalues: ReactModule (copy), SectionTitleWithActionModule (copy), SectionTitleModule (copy)
	if p1.onBack then
		return ReactModule.createElement(SectionTitleWithActionModule, {
			variant = "back",
			title = p1.title,
			leadingIconName = p1.leadingIconName,
			onActivated = p1.onBack
		})
	else
		return ReactModule.createElement(SectionTitleModule, { title = p1.title, leadingIconName = p1.leadingIconName })
	end
end