local Foundation = script:FindFirstAncestor("Foundation")
local CardMediaAspectRatioModule = require(Foundation.Enums.CardMediaAspectRatio)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local MediaScrimTypeModule = require(Foundation.Enums.MediaScrimType)
local _ = require(script.Parent.Types)
local FlagsModule = require(Foundation.Utility.Flags)
local ConstantsModule = require(Foundation.Constants)
local Ratio2x1 = CardMediaAspectRatioModule.Ratio2x1
local Ratio1x1 = CardMediaAspectRatioModule.Ratio1x1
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
		-- upvalues: CardMediaPlacementModule (copy), FlagsModule (copy), ConstantsModule (copy), config (copy), Ratio2x1 (copy), LeftToRightHeavy (copy), Ratio1x1 (copy), CardMediaAspectRatioModule (copy)
		if typeof(Image) == "string" then
			return {
				hasExplicitWidth = false,
				image = Image,
				placement = CardMediaPlacementModule.End,
				width = if FlagsModule.FoundationCardSideMediaAspectRatio then 0 else ConstantsModule.CARD_SIDE_MEDIA_DEFAULT_WIDTH,
				aspectRatio = config[Ratio2x1],
				scrimType = LeftToRightHeavy,
				sideAspectRatio = config[Ratio1x1]
			}
		elseif typeof(Image) == "table" then
			local Placement = Image.placement or CardMediaPlacementModule.End
			local IsPlacementMatch: boolean = Placement == CardMediaPlacementModule.Start or Placement == CardMediaPlacementModule.End
			local Width = if IsPlacementMatch then Image.width else nil
			
			return {
				image = Image.image,
				placement = Placement,
				width = if Width == nil then if FlagsModule.FoundationCardSideMediaAspectRatio then 0 else ConstantsModule.CARD_SIDE_MEDIA_DEFAULT_WIDTH else Width,
				aspectRatio = config[if Placement == CardMediaPlacementModule.Bottom and Image.aspectRatio ~= nil then Image.aspectRatio else Ratio2x1],
				scrimType = if Image.scrim and Image.scrim.type then Image.scrim.type else LeftToRightHeavy,
				sideAspectRatio = config[if Image.aspectRatio == CardMediaAspectRatioModule.Ratio16x9 then CardMediaAspectRatioModule.Ratio16x9 else Ratio1x1],
				hasExplicitWidth = Width ~= nil
			}
		else
			return nil
		end
	end,
	getBottomHeight = function(p1, p2): number
		-- upvalues: CardMediaPlacementModule (copy)
		return if p1 == nil or p1.placement ~= CardMediaPlacementModule.Bottom then 0 else math.round(p2 / p1.aspectRatio)
	end,
	getSideMediaWidth = function(p1, p2, p3: number, Enabled)
		-- upvalues: FlagsModule (copy), CardMediaPlacementModule (copy), ConstantsModule (copy)
		local FoundationCardSideMediaAspectRatio = FlagsModule.FoundationCardSideMediaAspectRatio
		
		if FoundationCardSideMediaAspectRatio then
			FoundationCardSideMediaAspectRatio = false
			
			if p1 ~= nil then
				local Placement = p1.placement
				FoundationCardSideMediaAspectRatio = (Placement == CardMediaPlacementModule.Start or Placement == CardMediaPlacementModule.End) and not p1.hasExplicitWidth
			end
		end
		if not FoundationCardSideMediaAspectRatio then
			return p1.width, false
		end
		local ScaledCARDSIDEMEDIAMAXWIDTHSCALE = p2 * ConstantsModule.CARD_SIDE_MEDIA_MAX_WIDTH_SCALE
		local ScaledSideAspectRatio = p3 * p1.sideAspectRatio
		
		if FlagsModule.FoundationCardBannerRefresh then
			local IsEnabled: boolean = Enabled == true or ScaledCARDSIDEMEDIAMAXWIDTHSCALE < ScaledSideAspectRatio
			
			return math.round(if IsEnabled then math.min(p3, ScaledCARDSIDEMEDIAMAXWIDTHSCALE) else math.min(ScaledSideAspectRatio, ScaledCARDSIDEMEDIAMAXWIDTHSCALE)), IsEnabled
		else
			return math.round((math.min(ScaledSideAspectRatio, ScaledCARDSIDEMEDIAMAXWIDTHSCALE))), false
		end
	end,
	needsMeasuredHeight = function(p1)
		-- upvalues: FlagsModule (copy), CardMediaPlacementModule (copy)
		local FoundationCardSideMediaAspectRatio = FlagsModule.FoundationCardSideMediaAspectRatio
		
		if FoundationCardSideMediaAspectRatio then
			FoundationCardSideMediaAspectRatio = false
			
			if p1 ~= nil then
				local Placement = p1.placement
				FoundationCardSideMediaAspectRatio = if Placement == CardMediaPlacementModule.Start then not p1.hasExplicitWidth else Placement == CardMediaPlacementModule.End and not p1.hasExplicitWidth
			end
		end
		return FoundationCardSideMediaAspectRatio
	end,
	isSidePlacement = function(End): boolean
		-- upvalues: CardMediaPlacementModule (copy)
		return End == CardMediaPlacementModule.Start or End == CardMediaPlacementModule.End
	end
}