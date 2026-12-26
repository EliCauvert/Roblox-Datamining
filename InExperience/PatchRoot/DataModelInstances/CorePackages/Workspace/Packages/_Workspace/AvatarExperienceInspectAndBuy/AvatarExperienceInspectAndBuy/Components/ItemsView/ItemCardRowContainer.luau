-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local ReactModule = require(Parent.React)
local AXCommonModule = require(Parent.AXCommon)
local _ = require(AvatarExperienceInspectAndBuy.Types)
local UseItemCardRowPropsModule = require(AvatarExperienceInspectAndBuy.Components.useItemCardRowProps)
local _ = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local CatalogRowItemCard = AXCommonModule.Components.CatalogItemCard.CatalogRowItemCard

return function(Frame)
	-- upvalues: UseItemCardRowPropsModule (copy), ReactModule (copy), CatalogRowItemCard (copy)
	return ReactModule.createElement(CatalogRowItemCard, (UseItemCardRowPropsModule(Frame.item, Frame.LayoutOrder, Frame.view, Frame.onItemCardActivated, Frame.itemCardWidth)))
end