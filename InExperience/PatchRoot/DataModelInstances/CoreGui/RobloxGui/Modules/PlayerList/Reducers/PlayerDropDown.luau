-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Actions = script.Parent.Parent.Actions

return (require(game:GetService("CorePackages").Packages.Rodux).createReducer({ isVisible = false, selectedPlayer = nil }, {
	[require(Actions.SetPlayerListVisibility).name] = function(p1, p2)
		return if p2.isVisible then p1 else { isVisible = false, selectedPlayer = nil }
	end,
	[require(Actions.OpenPlayerDropDown).name] = function(_, p1)
		return { isVisible = true, selectedPlayer = p1.selectedPlayer }
	end,
	[require(Actions.ClosePlayerDropDown).name] = function(p1, _)
		return { isVisible = false, selectedPlayer = p1.selectedPlayer }
	end,
	[require(Actions.RemovePlayer).name] = function(p1, p2)
		return if p2.player == p1.selectedPlayer then { isVisible = false, selectedPlayer = nil } else p1
	end
}))