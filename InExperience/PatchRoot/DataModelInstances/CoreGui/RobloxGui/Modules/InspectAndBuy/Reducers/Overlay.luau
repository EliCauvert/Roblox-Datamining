-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent

return require(game:GetService("CorePackages").Packages.Rodux).createReducer({ overlay = nil, overlayProps = {} }, {
	[require(Parent.Actions.OpenOverlay).name] = function(_, p1)
		return { overlay = p1.overlay, overlayProps = p1.overlayProps }
	end,
	[require(Parent.Actions.CloseOverlay).name] = function(_, _)
		return { overlay = nil, overlayProps = {} }
	end
})