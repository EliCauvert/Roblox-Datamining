-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return (require(game:GetService("CorePackages").Packages.Rodux).createReducer({ X = 1000, Y = 1000 }, {
	[require(script.Parent.Parent.Actions.SetScreenSize).name] = function(_, p1)
		return { X = p1.sizeX, Y = p1.sizeY }
	end
}))