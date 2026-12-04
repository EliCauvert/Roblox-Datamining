local Foundation = script:FindFirstAncestor("Foundation")
local CardMediaAspectRatioModule = require(Foundation.Enums.CardMediaAspectRatio)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local MediaScrimTypeModule = require(Foundation.Enums.MediaScrimType)
local _ = require(script.Parent.Types)
local Ratio2x1 = CardMediaAspectRatioModule.Ratio2x1
local LeftToRightHeavy = MediaScrimTypeModule.LeftToRightHeavy
local config = {
	[CardMediaAspectRatioModule.Ratio1x1] = 1,
	[CardMediaAspectRatioModule.Ratio5x4] = 1.25,
	[CardMediaAspectRatioModule.Ratio4x3] = 1.3333333333333333,
	[CardMediaAspectRatioModule.Ratio3x2] = 1.5,
	[CardMediaAspectRatioModule.Ratio16x9] = 1.7777777777777777,
	[CardMediaAspectRatioModule.Ratio2x1] = 2
}

return {
	resolve = function(Image)
		-- upvalues: CardMediaPlacementModule (copy), config (copy), Ratio2x1 (copy), LeftToRightHeavy (copy)
		if typeof(Image) == "string" then
			return {
				width = 136,
				image = Image,
				placement = CardMediaPlacementModule.End,
				aspectRatio = config[Ratio2x1],
				scrimType = LeftToRightHeavy
			}
		elseif typeof(Image) == "table" then
			local Placement = Image.placement or CardMediaPlacementModule.End
			
			return {
				image = Image.image,
				placement = Placement,
				width = if Placement == CardMediaPlacementModule.End and Image.width ~= nil then Image.width else 136,
				aspectRatio = config[if Placement == CardMediaPlacementModule.Bottom and Image.aspectRatio ~= nil then Image.aspectRatio else Ratio2x1],
				scrimType = if Image.scrim and Image.scrim.type then Image.scrim.type else LeftToRightHeavy
			}
		else
			return nil
		end
	end,
	getBottomHeight = function(p1, p2): number
		-- upvalues: CardMediaPlacementModule (copy)
		return if p1 == nil or p1.placement ~= CardMediaPlacementModule.Bottom then 0 else math.round(p2 / p1.aspectRatio)
	end
}