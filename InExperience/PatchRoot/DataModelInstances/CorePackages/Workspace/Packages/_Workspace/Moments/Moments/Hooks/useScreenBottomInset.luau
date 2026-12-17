local Parent = script:FindFirstAncestor("Moments").Parent
local AppNavBarModule = require(Parent.AppNavBar)
local AppSystemBarModule = require(Parent.AppSystemBar)
local FFlagMomentsFeedAboveNavBar = require(Parent.SharedFlags).FFlagMomentsFeedAboveNavBar
local UseNavBarSizeFunction = AppNavBarModule.useNavBarSize
local UseNavBarPlacementFunction = AppNavBarModule.useNavBarPlacement
local Placement = AppNavBarModule.Placement

return function()
	-- upvalues: UseNavBarPlacementFunction (copy), UseNavBarSizeFunction (copy), FFlagMomentsFeedAboveNavBar (copy), AppSystemBarModule (copy), Placement (copy)
	local UseNavBarPlacementResult = UseNavBarPlacementFunction()
	local UseNavBarSizeResult = UseNavBarSizeFunction()
	local BOTTOMBARSIZE = if FFlagMomentsFeedAboveNavBar then AppSystemBarModule.Constants.BOTTOM_BAR_SIZE else UseNavBarSizeResult
	
	return if UseNavBarPlacementResult == Placement.Bottom then BOTTOMBARSIZE else 0
end