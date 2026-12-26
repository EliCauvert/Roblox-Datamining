-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseUserProfileInfoModule = require(BuildExperience.Components.UserPicker.useUserProfileInfo)
local Text = FoundationModule.Text

return function(p1)
	-- upvalues: UseUserProfileInfoModule (copy), ReactModule (copy), Text (copy)
	local UseUserProfileInfoModuleResult = UseUserProfileInfoModule(p1.userId)
	
	return ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-body-medium text-align-x-left content-default",
		LayoutOrder = p1.layoutOrder,
		Text = if UseUserProfileInfoModuleResult.displayName == "" then p1.unknownText else UseUserProfileInfoModuleResult.displayName
	})
end