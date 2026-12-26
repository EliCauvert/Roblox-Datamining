-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent

return require(Parent.Rodux).createReducer(require(Parent.AvatarExperienceNavigation).AvatarRoute.AvatarRoute.new({}), {
	[require(AvatarExperienceRodux.Actions.SetAvatarSceneRoute).name] = function(_, p1)
		return p1.avatarRoute
	end
})