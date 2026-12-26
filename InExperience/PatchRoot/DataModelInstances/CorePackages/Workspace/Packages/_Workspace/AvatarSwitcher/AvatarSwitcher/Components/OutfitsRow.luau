-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local OutfitTileModule = require(AvatarSwitcher.Components.OutfitTile)
local _ = require(AvatarSwitcher.types)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), OutfitTileModule (copy), FoundationModule (copy)
	local Elements = {}
	
	for Column, Outfit in p1.outfits do
		Elements["Outfit" .. (Outfit.id or Column)] = ReactModule.createElement(OutfitTileModule, {
			outfitInfo = Outfit,
			disabled = p1.disabled,
			LayoutOrder = Column,
			gridPosition = { row = p1.rowNumber, column = Column }
		})
	end
	for i = #p1.outfits + 1, p1.desiredItemsCount do
		Elements["Filler" .. i] = ReactModule.createElement(FoundationModule.View, { tag = "size-full-0", LayoutOrder = i })
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row size-full-0 auto-y gap-medium flex-x-fill padding-bottom-large"
	}, Elements)
end)