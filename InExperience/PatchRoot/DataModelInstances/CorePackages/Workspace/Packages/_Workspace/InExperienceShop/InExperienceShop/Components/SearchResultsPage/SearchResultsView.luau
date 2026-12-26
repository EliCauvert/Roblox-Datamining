-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local View = FoundationModule.View
local Text = FoundationModule.Text
local ScrollView = FoundationModule.ScrollView
local ItemRowModule = require(InExperienceShop.Components.ItemRow)
local AnalyticsModule = require(InExperienceShop.Analytics)
local ShopPageType = if AnalyticsModule then AnalyticsModule.Constants.ShopPageType else nil
local ShopPageType1 = require(InExperienceShop.Analytics.Constants).ShopPageType
local UseShopImpressionsDetectorModule = require(InExperienceShop.Hooks.useShopImpressionsDetector)
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local Formatted = string.format("Type at least %d characters to search", ConstantsModule.SEARCH_MIN_LENGTH)
local Config = { emptyText = "CommonUI.Messages.Response.NoResults" }

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), UseShopImpressionsDetectorModule (copy), ShopPageType (copy), ReactModule (copy), ItemRowModule (copy), ShopPageType1 (copy), Formatted (copy), View (copy), ScrollView (copy), FoundationModule (copy), Text (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local UseShopImpressionsDetectorModuleResult = UseShopImpressionsDetectorModule({
		isPageActive = true,
		externalScrollSignal = nil,
		pageType = if ShopPageType then ShopPageType.Search else ""
	})
	local UseResult = ReactModule.useCallback(function(_)
		-- upvalues: UseShopImpressionsDetectorModuleResult (copy)
		UseShopImpressionsDetectorModuleResult.onLayoutChange()
	end, { UseShopImpressionsDetectorModuleResult.onLayoutChange })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), ReactModule (upval), ItemRowModule (upval), ShopPageType1 (upval)
		if Frame.state ~= "results" then
			return {}
		end
		local Elements = {}
		
		for LayoutOrder, Row in Frame.rows do
			Elements["Row" .. LayoutOrder] = ReactModule.createElement(ItemRowModule, {
				items = Row,
				columnCount = Frame.columnCount,
				rowIndex = LayoutOrder,
				onItemActivated = Frame.onItemActivated,
				shopPageType = if ShopPageType1 then ShopPageType1.Search else nil,
				LayoutOrder = LayoutOrder
			})
		end
		return Elements
	end, {
		Frame.rows,
		Frame.columnCount,
		Frame.onItemActivated,
		Frame.state
	})
	local Formatted1 = if Frame.state == "hint" then Formatted elseif Frame.state == "empty" then UseLocalizationResult.emptyText else nil
	
	return ReactModule.createElement(View, {
		tag = "fill size-full-0",
		testId = "SearchResultsView",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Scroll = if Formatted1 == nil then ReactModule.createElement(ScrollView, {
			Size = UDim2.fromScale(1, 1),
			onCanvasPositionChanged = UseResult,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromScale(1, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				scrollBarVisibility = FoundationModule.Enums.Visibility.None
			}
		}, {
			Content = ReactModule.createElement(View, {
				tag = "col gap-medium size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium",
				ref = UseShopImpressionsDetectorModuleResult.gridRef,
				onAbsoluteSizeChanged = function(_)
					-- upvalues: UseShopImpressionsDetectorModuleResult (copy)
					UseShopImpressionsDetectorModuleResult.onLayoutChange()
				end
			}, UseMemoResult)
		}) else nil,
		ImpressionsDetector = UseShopImpressionsDetectorModuleResult.impressionsDetector,
		Message = if Formatted1 == nil then nil else ReactModule.createElement(View, {
			tag = "col align-x-center align-y-center size-full padding-x-xlarge padding-y-xlarge",
			testId = "SearchResultsMessage"
		}, {
			Label = ReactModule.createElement(Text, {
				tag = "auto-xy text-body-medium text-align-x-center content-default",
				Text = Formatted1
			})
		})
	})
end