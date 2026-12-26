-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.AvatarExperienceModel)
local _ = require(AvatarExperienceInspectAndBuy.Types)
local _ = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local _ = require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)
local SelectableCardRowContainerModule = require(AvatarExperienceInspectAndBuy.Components.Common.SelectableItemCardRow.SelectableCardRowContainer)
local Flags = { isShopContext = true }

return function(Frame)
	-- upvalues: Flags (copy), ReactModule (copy), SelectableCardRowContainerModule (copy), FoundationModule (copy)
	local Rows = Frame.rows
	local PriceStatusLabels = Frame.priceStatusLabels
	local ItemSubTypeLabels = Frame.itemSubTypeLabels
	local ItemCardWidth = Frame.itemCardWidth
	local OnSelectionChangedFunction = Frame.onSelectionChanged
	local PriceOptions = Frame.priceOptions or Flags
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Rows (copy), ItemSubTypeLabels (copy), PriceStatusLabels (copy), ItemCardWidth (copy), OnSelectionChangedFunction (copy), PriceOptions (copy), ReactModule (upval), SelectableCardRowContainerModule (upval)
		local Elements = {}
		
		for LayoutOrder, Row in Rows do
			local IsEquipped = Row.isEquipped
			local ItemSubTypeLabel = if ItemSubTypeLabels == nil or Row.itemData.itemType == nil then nil else ItemSubTypeLabels[Row.itemData.itemType]
			Elements[if Row.itemData and Row.itemData.id ~= nil and Row.itemData.itemType ~= nil then "Row_" .. tostring(Row.itemData.id) .. "-" .. tostring(Row.itemData.itemType) else "Row_" .. tostring(LayoutOrder)] = ReactModule.createElement(SelectableCardRowContainerModule, {
				isSelectionEnabled = true,
				itemData = Row.itemData,
				priceStatusLabels = PriceStatusLabels,
				itemSubTypeLabel = if ItemSubTypeLabel == nil or Row.itemData.itemSubType == nil then nil else ItemSubTypeLabel[tostring(Row.itemData.itemSubType)],
				LayoutOrder = LayoutOrder,
				itemCardWidth = ItemCardWidth,
				isSelected = IsEquipped,
				onSelectionChanged = OnSelectionChangedFunction,
				onItemCardActivated = function(p1)
					-- upvalues: OnSelectionChangedFunction (upval), IsEquipped (copy)
					OnSelectionChangedFunction(p1, not IsEquipped)
				end,
				priceOptions = PriceOptions
			})
		end
		return Elements
	end, {
		Rows, PriceStatusLabels, ItemSubTypeLabels, ItemCardWidth,
		OnSelectionChangedFunction, PriceOptions
	})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col gap-medium size-full-0 auto-y",
		testId = "SelectableItemCardList",
		LayoutOrder = Frame.LayoutOrder
	}, UseMemoResult)
end