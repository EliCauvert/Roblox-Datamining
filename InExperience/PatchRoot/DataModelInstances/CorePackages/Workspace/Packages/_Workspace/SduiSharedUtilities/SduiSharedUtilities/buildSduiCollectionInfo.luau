-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local CollectionViewsModule = require(Parent.CollectionViews)
local DisplayModule = require(Parent.Display)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetPreferredTextSizeLineBudgetModule = require(SduiSharedUtilities.getPreferredTextSizeLineBudget)
local FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx = SharedFlagsModule.FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlagsModule.FFlagSduiPreferredTextSizeLineBudgets

return function(p1, p2, p3)
	-- upvalues: DisplayModule (copy), CollectionViewsModule (copy), FFlagSduiPreferredTextSizeLineBudgets (copy), Parent (copy), GetPreferredTextSizeLineBudgetModule (copy), FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx (copy)
	local DisplayStore = DisplayModule.GetDisplayStore(false)
	local MainCollectionLayoutStore = CollectionViewsModule.getMainCollectionLayoutStore(false)
	local ViewportSize = DisplayStore.getViewportSize(false)
	local TopBarHeight = DisplayStore.getTopBarHeight(false)
	local PlatformScale: number = DisplayStore.getPlatformScale(false)
	local PlatformScale1 = if PlatformScale and PlatformScale > 0 then PlatformScale else 1
	local DesignSpaceContainerWidth = MainCollectionLayoutStore.getDesignSpaceContainerWidth(false)
	local NumItemsForAllCategories = MainCollectionLayoutStore.getNumItemsForAllCategories(false)
	local YRatio = (ViewportSize.Y - TopBarHeight) / PlatformScale1
	local NewDesignSpaceContainerWidth = DesignSpaceContainerWidth / math.max(1, NumItemsForAllCategories[p1] or 1) * p2.Scale + p2.Offset
	
	if FFlagSduiPreferredTextSizeLineBudgets then
		local Largest = math.max(p3 or 0, 0)
		
		if Largest > 0 then
			NewDesignSpaceContainerWidth += GetPreferredTextSizeLineBudgetModule(require(Parent.TextSize).getTextSizeStore(false).getTextSizeOffset(false) or 0, Largest) / PlatformScale1
		end
	end
	local NewFIntLuaAppSduiCarouselPlaceholderHeaderHeightPx = FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx + 12 + NewDesignSpaceContainerWidth + 16
	
	return {
		items_per_row = NumItemsForAllCategories,
		rows_above_fold = if NewFIntLuaAppSduiCarouselPlaceholderHeaderHeightPx > 0 then math.max(1, (math.floor(YRatio / NewFIntLuaAppSduiCarouselPlaceholderHeaderHeightPx))) + 1 else 1
	}
end