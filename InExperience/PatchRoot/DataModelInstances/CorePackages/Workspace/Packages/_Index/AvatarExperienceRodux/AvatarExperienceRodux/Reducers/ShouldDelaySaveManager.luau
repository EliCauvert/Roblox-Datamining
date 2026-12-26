-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")

return require(AvatarExperienceRodux.Parent.Rodux).createReducer(false, {
	[require(AvatarExperienceRodux.Actions.AddSaveDelay).name] = function(_, _): boolean
		return true
	end,
	[require(AvatarExperienceRodux.Actions.RemoveSaveDelay).name] = function(_, _): boolean
		return false
	end
})