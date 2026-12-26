-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local _ = require(Parent.DataHydration)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local GameTileConstantsModule = require(GameTile.GameTileConstants)
local ResolveIarcRatingIconModule = require(GameTile.Overlays.resolveIarcRatingIcon)

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), ResolveIarcRatingIconModule (copy), GameTileConstantsModule (copy), ReactModule (copy), FoundationModule (copy)
	local UseTokensResult = UseTokensFunction()
	local ResolveIarcRatingIconModuleResult = ResolveIarcRatingIconModule(p1.gameInfo, p1.preferMinimized)
	
	if ResolveIarcRatingIconModuleResult then
		local MinimizedIconHeight = if ResolveIarcRatingIconModuleResult.isMinimized then p1.minimizedIconHeight else p1.fullIconHeight
		local ImageBottomRightResult, ImageBottomRightResult2 = GameTileConstantsModule.TileBadgePositionCalculators.ImageBottomRight(UseTokensResult.Padding.Medium)
		
		return ReactModule.createElement(FoundationModule.Image, {
			testId = "game-tile-iarc-rating-icon",
			Image = ResolveIarcRatingIconModuleResult.contentId,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(math.round(MinimizedIconHeight * ResolveIarcRatingIconModuleResult.aspectRatio), (math.round(MinimizedIconHeight))),
			Position = ImageBottomRightResult,
			AnchorPoint = ImageBottomRightResult2
		})
	else
		return nil
	end
end)