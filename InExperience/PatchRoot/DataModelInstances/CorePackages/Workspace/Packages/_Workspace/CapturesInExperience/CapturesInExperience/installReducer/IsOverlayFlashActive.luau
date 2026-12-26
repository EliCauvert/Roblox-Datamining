-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent

return require(Parent.Parent.Rodux).createReducer(false, {
	[require(Parent.Actions.OverlayFlashActivated).name] = function(_, _): boolean
		return true
	end,
	[require(Parent.Actions.OverlayFlashDeactivated).name] = function(_, _): boolean
		return false
	end
})