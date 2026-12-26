-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.3ms ]]

local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local TextSizeModule = require(Parent.TextSize)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local Tooltip = FoundationModule.Tooltip
local UseTokensFunction = FoundationModule.Hooks.useTokens
local IconName = FoundationModule.Enums.IconName
local PopoverSide = FoundationModule.Enums.PopoverSide
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local Config = {
	pendingReceiptTooltip = "Purchasing.PurchaseDialog.Message.PendingDeveloperProductOnHome"
}

local function resolveTag(BasePriceContentTag, PendingReceiptTooltip) --[[ Line: 111 | Recovered 14 calls inlined by the compiler ]]
	return if typeof(BasePriceContentTag) == "string" and BasePriceContentTag ~= "" then BasePriceContentTag else PendingReceiptTooltip
end

local function resolveIconStyle(BasePriceRobuxIconSize, Emphasis) --[[ Line: 118 | Recovered 5 calls inlined by the compiler ]]
	return if BasePriceRobuxIconSize == nil then Emphasis else BasePriceRobuxIconSize
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), Config (copy), TextSizeModule (copy), ReactModule (copy), View (copy), Text (copy), Icon (copy), IconName (copy), Tooltip (copy), PopoverSide (copy), PopoverAlign (copy), resolveTag (copy), resolveIconStyle (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local PendingReceiptsCountText = p1.pendingReceiptsCountText
	local IsNotPendingReceiptsCountTextMatch: boolean = typeof(PendingReceiptsCountText) == "string" and PendingReceiptsCountText ~= ""
	local PendingReceiptsCountText1 = if IsNotPendingReceiptsCountTextMatch then PendingReceiptsCountText else nil
	local PendingReceiptsTooltipText = p1.pendingReceiptsTooltipText
	local ResolveTagResult = if IsNotPendingReceiptsCountTextMatch then resolveTag(PendingReceiptsTooltipText, UseLocalizationResult.pendingReceiptTooltip) else nil
	local IsNotTitleMatch: boolean = typeof(p1.title) == "string" and p1.title ~= ""
	local TitleMaxLines = if p1.titleMaxLines == nil or not (p1.titleMaxLines > 0) then 2 else p1.titleMaxLines
	local ResolveIconStyleResult = resolveIconStyle(p1.titleFontStyle, UseTokensResult.Typography.TitleMedium)
	local TextSizeOffset = TextSizeModule.getTextSizeStore(false).getTextSizeOffset(false)
	local CeiledTitleMaxLines: number = if IsNotTitleMatch then math.ceil(TitleMaxLines * (ResolveIconStyleResult.LineHeight * ResolveIconStyleResult.FontSize + TextSizeOffset)) else 0
	local IsNotPriceTextMatch: boolean = typeof(p1.priceText) == "string" and p1.priceText ~= ""
	local IsNotBasePriceTextMatch: boolean = IsNotPriceTextMatch and (p1.showBasePriceCrossed == true and (p1.basePriceText ~= nil and p1.basePriceText ~= ""))
	local IsHideRobuxIconInPrice = p1.hideRobuxIconInPrice == true
	local IsNotPriceTextMatch1: boolean = IsNotPriceTextMatch or IsNotPendingReceiptsCountTextMatch
	local Small = resolveIconStyle(p1.priceRobuxIconSize, "Small")
	local PriceRobuxIconStyle = p1.priceRobuxIconStyle
	local Emphasis = UseTokensResult.Color.Content.Emphasis
	local ResolveIconStyleResult1 = resolveIconStyle(PriceRobuxIconStyle, Emphasis)
	local XSmall = resolveIconStyle(p1.basePriceRobuxIconSize, "XSmall")
	local BasePriceRobuxIconStyle = p1.basePriceRobuxIconStyle
	local Muted = UseTokensResult.Color.Content.Muted
	local ResolveIconStyleResult2 = resolveIconStyle(BasePriceRobuxIconStyle, Muted)
	local CreateElementFunction = ReactModule.createElement
	local Tag = p1.tag
	local Data = {
		LayoutOrder = p1.layoutOrder,
		tag = resolveTag(Tag, "col fill auto-xy"),
		testId = p1.testId
	}
	local T = {}
	local Element = nil
	
	if IsNotTitleMatch then
		local TitleTag = p1.titleTag
		Element = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			TextWrapped = true,
			Text = p1.title,
			TextTruncate = Enum.TextTruncate.AtEnd,
			fontStyle = ResolveIconStyleResult,
			Size = UDim2.new(1, 0, 0, CeiledTitleMaxLines),
			tag = resolveTag(TitleTag, "size-full-0 text-wrap text-align-x-left text-truncate-end content-emphasis"),
			testId = if p1.testId then `{p1.testId}--title` else nil
		})
	else
		Element = nil
	end
	T.Title = Element
	local PriceRow = nil
	
	if IsNotPriceTextMatch1 then
		local CreateElementFunction5 = ReactModule.createElement
		local PriceRowTag = p1.priceRowTag
		local Data1 = {
			LayoutOrder = 2,
			tag = resolveTag(PriceRowTag, "row align-y-center gap-small auto-xy"),
			testId = if p1.testId then `{p1.testId}--price-row` else nil
		}
		local T1 = {}
		local Element1 = nil
		
		if IsNotPriceTextMatch then
			local CurrentPriceTag = p1.currentPriceTag
			local PriceTextTag = p1.priceTextTag
			Element1 = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = resolveTag(CurrentPriceTag, "row align-y-center gap-xsmall auto-xy"),
				testId = if p1.testId then `{p1.testId}--current-price` else nil
			}, {
				RobuxIcon = if IsHideRobuxIconInPrice then nil else ReactModule.createElement(Icon, {
					LayoutOrder = 1,
					name = IconName.Robux,
					size = Small,
					style = ResolveIconStyleResult1,
					testId = if p1.testId then `{p1.testId}--price-robux-icon` else nil
				}),
				Price = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					Text = p1.priceText,
					tag = resolveTag(PriceTextTag, "auto-xy text-align-x-left text-body-medium content-emphasis")
				})
			})
		else
			Element1 = nil
		end
		T1.CurrentPrice = Element1
		local Element2 = nil
		
		if IsNotBasePriceTextMatch then
			local CreateElementFunction1 = ReactModule.createElement
			local BasePriceTag = p1.basePriceTag
			local Data11 = {
				LayoutOrder = 2,
				tag = resolveTag(BasePriceTag, "auto-xy"),
				testId = if p1.testId then `{p1.testId}--base-price` else nil
			}
			local CreateElementFunction3 = ReactModule.createElement
			local BasePriceContentTag = p1.basePriceContentTag
			local Data2 = {
				tag = resolveTag(BasePriceContentTag, "row align-y-center gap-xsmall auto-xy")
			}
			local BasePriceTextTag = p1.basePriceTextTag
			local StrikethroughTag = p1.strikethroughTag
			Element2 = CreateElementFunction1(View, Data11, {
				Content = CreateElementFunction3(View, Data2, {
					RobuxIcon = ReactModule.createElement(Icon, {
						LayoutOrder = 1,
						name = IconName.Robux,
						size = XSmall,
						style = ResolveIconStyleResult2,
						testId = if p1.testId then `{p1.testId}--base-price-robux-icon` else nil
					}),
					Price = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						Text = p1.basePriceText,
						tag = resolveTag(BasePriceTextTag, "auto-xy text-align-x-left text-body-small content-muted")
					})
				}),
				Strikethrough = ReactModule.createElement(View, {
					ZIndex = 2,
					tag = resolveTag(StrikethroughTag, "bg-system-neutral position-center-center anchor-center-center"),
					Size = UDim2.new(1, 0, 0, 1),
					testId = if p1.testId then `{p1.testId}--base-price-strikethrough` else nil
				})
			})
		else
			Element2 = nil
		end
		T1.BasePrice = Element2
		local OwnedCount = nil
		
		if IsNotPendingReceiptsCountTextMatch then
			local CreateElementFunction2 = ReactModule.createElement
			local OwnedCountTag = p1.ownedCountTag
			local Data3 = {
				LayoutOrder = 3,
				tag = resolveTag(OwnedCountTag, "row align-y-center gap-xsmall auto-xy"),
				testId = if p1.testId then `{p1.testId}--owned-count` else nil
			}
			local T11 = {}
			local Element3 = nil
			
			if IsNotPriceTextMatch then
				local CreateElementFunction4 = ReactModule.createElement
				local OwnedCountSeparatorText = p1.ownedCountSeparatorText
				local Text1 = resolveTag(OwnedCountSeparatorText, "·")
				local OwnedCountSeparatorTag = p1.ownedCountSeparatorTag
				Element3 = CreateElementFunction4(Text, {
					LayoutOrder = 1,
					Text = Text1,
					tag = resolveTag(OwnedCountSeparatorTag, "auto-xy text-body-medium content-default"),
					testId = if p1.testId then `{p1.testId}--owned-count-separator` else nil
				})
			else
				Element3 = nil
			end
			T11.Dot = Element3
			local OwnedCountTextTag = p1.ownedCountTextTag
			T11.Label = ReactModule.createElement(Tooltip, {
				LayoutOrder = 2,
				title = "",
				text = ResolveTagResult,
				side = PopoverSide.Top,
				align = PopoverAlign.Center
			}, ReactModule.createElement(View, {
				tag = "auto-xy",
				onStateChanged = function(_) end,
				testId = if p1.testId then `{p1.testId}--owned-count-tooltip` else nil
			}, {
				Text = ReactModule.createElement(Text, {
					Text = PendingReceiptsCountText1,
					tag = resolveTag(OwnedCountTextTag, "auto-xy text-body-medium content-muted"),
					testId = if p1.testId then `{p1.testId}--owned-count-label` else nil
				})
			}))
			OwnedCount = CreateElementFunction2(View, Data3, T11)
		else
			OwnedCount = nil
		end
		T1.OwnedCount = OwnedCount
		PriceRow = CreateElementFunction5(View, Data1, T1)
	else
		PriceRow = nil
	end
	T.PriceRow = PriceRow
	
	return CreateElementFunction(View, Data, T)
end)