-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local ReactModule = require(Parent.React)
local AXCommonModule = require(Parent.AXCommon)
local SuggestedItemModule = require(AvatarExperienceSearch.Components.SuggestedItem)
local DividerModule = require(AvatarExperienceSearch.Components.Divider)
local AXRecentlyViewedSearchItemsIXPTest = AXCommonModule.Experiments.AXRecentlyViewedSearchItemsIXPTest

return function(p1)
	-- upvalues: ReactModule (copy), SuggestedItemModule (copy), DividerModule (copy), AXRecentlyViewedSearchItemsIXPTest (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), p1 (copy), SuggestedItemModule (upval), DividerModule (upval)
		local Data = {
			Layout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical
			})
		}
		
		for LayoutOrder, Item in p1.items do
			Data[`SuggestedItem{LayoutOrder}`] = ReactModule.createElement("Frame", {
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.XY,
				AnchorPoint = Vector2.new(0, 0),
				Position = UDim2.new(0, 0, 0, 0),
				LayoutOrder = LayoutOrder
			}, {
				ItemLayout = ReactModule.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical
				}),
				Item = ReactModule.createElement(SuggestedItemModule, {
					layoutOrder = 0,
					text = Item.text,
					type = Item.type,
					onActivate = Item.onActivate,
					onTrailingButtonActivate = Item.onRemove,
					ref = if LayoutOrder == 1 then p1.firstSuggestedItemRef else nil
				}),
				Divider = if LayoutOrder < #p1.items then ReactModule.createElement(DividerModule, { layoutOrder = 1 }) else nil
			})
		end
		return Data
	end, { p1.items })
	
	return ReactModule.createElement("ScrollingFrame", {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		Selectable = false,
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		AutomaticSize = if AXRecentlyViewedSearchItemsIXPTest.isEnabled() and p1.disableScroll then Enum.AutomaticSize.Y else nil,
		CanvasSize = UDim2.fromScale(1, 1),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Size = UDim2.fromScale(1, 1)
	}, UseMemoResult)
end