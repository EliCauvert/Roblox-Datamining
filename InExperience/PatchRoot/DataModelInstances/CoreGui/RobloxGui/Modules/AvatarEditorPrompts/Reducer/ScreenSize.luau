-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return (require(game:GetService("CorePackages").Packages.Rodux).createReducer(Vector2.new(0, 0), {
	[require(script.Parent.Parent.Actions.ScreenSizeUpdated).name] = function(_, p1)
		return p1.screenSize
	end
}))