-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("GameTile").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(p1, AnchorSpaceSize, AnchorSpacePosition)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	return function(p2)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), p1 (copy), AnchorSpaceSize (copy), AnchorSpacePosition (copy)
		p2:dispatch(SetCentralOverlayFunction(CentralOverlayType.PlacesList, {
			game = p1,
			anchorSpaceSize = AnchorSpaceSize,
			anchorSpacePosition = AnchorSpacePosition
		}))
	end
end