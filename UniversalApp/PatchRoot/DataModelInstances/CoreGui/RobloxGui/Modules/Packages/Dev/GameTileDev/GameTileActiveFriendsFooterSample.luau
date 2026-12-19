local Parent = script:FindFirstAncestor("GameTileDev").Parent.Parent
local _ = Parent.GameTile.Components.GameTileActiveFriendsFooter
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		footerState = ConstantGetterModule({
			text = "Builderman and 2 others are playing",
			footer = { textIconGap = 4 },
			avatars = {
				{ userId = 156, userPresence = "InGame" },
				{ userId = 1, userPresence = "InGame" },
				{ userId = 261, userPresence = "InGame" }
			}
		}),
		onActivated = function() end
	}
end