-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return (require(game:GetService("CorePackages").Packages.Rodux).createReducer({ preferredTransparency = 1, reducedMotion = false }, {
	[require(script.Parent.Parent.Actions.SetSettings).name] = function(_, p1)
		return {
			preferredTransparency = p1.preferredTransparency,
			reducedMotion = p1.reducedMotion
		}
	end
}))