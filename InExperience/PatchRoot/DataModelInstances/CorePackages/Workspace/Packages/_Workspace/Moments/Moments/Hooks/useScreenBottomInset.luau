-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppNavBarModule = require(Parent.AppNavBar)
local AppSystemBarModule = require(Parent.AppSystemBar)
local FFlagMomentsFeedAboveNavBarModule = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local UseNavBarSizeFunction = AppNavBarModule.useNavBarSize
local UseNavBarPlacementFunction = AppNavBarModule.useNavBarPlacement
local Placement = AppNavBarModule.Placement

return function()
	-- upvalues: UseNavBarPlacementFunction (copy), UseNavBarSizeFunction (copy), FFlagMomentsFeedAboveNavBarModule (copy), AppSystemBarModule (copy), Placement (copy)
	local UseNavBarPlacementResult = UseNavBarPlacementFunction()
	local UseNavBarSizeResult = UseNavBarSizeFunction()
	local BottomBarSize = if FFlagMomentsFeedAboveNavBarModule then AppSystemBarModule.Constants.BOTTOM_BAR_SIZE else UseNavBarSizeResult
	
	return if UseNavBarPlacementResult == Placement.Bottom then BottomBarSize else 0
end