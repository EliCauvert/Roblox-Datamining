-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent

return require(game:GetService("CorePackages").Packages.Rodux).createReducer(true, {
	[require(Parent.Actions.ShowMenu).name] = function(_, _): boolean
		return true
	end,
	[require(Parent.Actions.HideMenu).name] = function(_, _): boolean
		return false
	end
})