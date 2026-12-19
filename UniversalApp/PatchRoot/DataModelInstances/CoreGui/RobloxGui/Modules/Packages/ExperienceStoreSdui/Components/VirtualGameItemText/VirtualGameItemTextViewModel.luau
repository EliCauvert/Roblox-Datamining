local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local CreateLazyTooltipModule = require(Parent.Tooltip.createLazyTooltip)

local function _(p1, p2)
	return if typeof(p1) == "string" and p1 ~= "" then p1 else p2
end

local _ = function(p1): boolean
	return typeof(p1) == "string" and p1 ~= ""
end

return function(p1)
	-- upvalues: GetStoreModule (copy), GetRuntimeHostFunction (copy), CreateLazyTooltipModule (copy), GetLocalizationStoreFunction (copy)
	local StoreModule = GetStoreModule()
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	
	local function _(p2): boolean
		-- upvalues: p1 (copy)
		local PendingReceiptsCountText = p1.inputs(p2).pendingReceiptsCountText
		
		return typeof(PendingReceiptsCountText) == "string" and PendingReceiptsCountText ~= ""
	end
	
	local function content(p2)
		-- upvalues: p1 (copy), StoreModule (copy), DisplayStore (copy)
		local InputsResult = p1.inputs(p2)
		local Tokens = StoreModule.getTokens(p2)
		local Title = InputsResult.title
		local IsNotTitleMatch: boolean = typeof(Title) == "string" and Title ~= ""
		local PriceText = InputsResult.priceText
		local IsNotPriceTextMatch: boolean = typeof(PriceText) == "string" and PriceText ~= ""
		local Flag: boolean = IsNotPriceTextMatch
		
		if Flag then
			Flag = false
			
			if InputsResult.showBasePriceCrossed == true then
				local BasePriceText = InputsResult.basePriceText
				Flag = typeof(BasePriceText) == "string" and BasePriceText ~= ""
			end
		end
		local PendingReceiptsCountText = InputsResult.pendingReceiptsCountText
		local IsNotPendingReceiptsCountTextMatch: boolean = typeof(PendingReceiptsCountText) == "string" and PendingReceiptsCountText ~= ""
		local Title1 = nil
		
		if IsNotTitleMatch then
			local TitleFontStyle = InputsResult.titleFontStyle or Tokens.Typography.TitleMedium
			local TitleTag = InputsResult.titleTag
			Title1 = {
				text = InputsResult.title,
				tag = if typeof(TitleTag) == "string" and TitleTag ~= "" then TitleTag else "size-full-0 text-wrap text-align-x-left text-truncate-end content-emphasis",
				fontStyle = TitleFontStyle,
				height = math.ceil((if InputsResult.titleMaxLines == nil or InputsResult.titleMaxLines <= 0 then 2 else InputsResult.titleMaxLines) * (TitleFontStyle.LineHeight * TitleFontStyle.FontSize + DisplayStore.getTextSizeOffset(p2)))
			}
		end
		local Price = nil
		
		if IsNotPriceTextMatch then
			local PriceTextTag = InputsResult.priceTextTag
			local PriceTextTag1 = if typeof(PriceTextTag) == "string" and PriceTextTag ~= "" then PriceTextTag else "auto-xy text-align-x-left text-body-medium content-emphasis"
			local CurrentPriceTag = InputsResult.currentPriceTag
			Price = {
				text = InputsResult.priceText,
				tag = PriceTextTag1,
				rowTag = if typeof(CurrentPriceTag) == "string" and CurrentPriceTag ~= "" then CurrentPriceTag else "row align-y-center gap-xsmall auto-xy",
				iconSize = if InputsResult.hideRobuxIconInPrice == true then nil else InputsResult.priceRobuxIconSize or "Small",
				iconStyle = InputsResult.priceRobuxIconStyle or Tokens.Color.Content.Emphasis
			}
		end
		local BasePrice = nil
		
		if Flag then
			local BasePriceTag = InputsResult.basePriceTag
			local BasePriceTag1 = if typeof(BasePriceTag) == "string" and BasePriceTag ~= "" then BasePriceTag else "auto-xy"
			local BasePriceContentTag = InputsResult.basePriceContentTag
			local BasePriceContentTag1 = if typeof(BasePriceContentTag) == "string" and BasePriceContentTag ~= "" then BasePriceContentTag else "row align-y-center gap-xsmall auto-xy"
			local BasePriceTextTag = InputsResult.basePriceTextTag
			local BasePriceTextTag1 = if typeof(BasePriceTextTag) == "string" and BasePriceTextTag ~= "" then BasePriceTextTag else "auto-xy text-align-x-left text-body-small content-muted"
			local StrikethroughTag = InputsResult.strikethroughTag
			BasePrice = {
				text = InputsResult.basePriceText,
				tag = BasePriceTag1,
				contentTag = BasePriceContentTag1,
				textTag = BasePriceTextTag1,
				strikethroughTag = if typeof(StrikethroughTag) == "string" and StrikethroughTag ~= "" then StrikethroughTag else "bg-system-neutral position-center-center anchor-center-center",
				iconSize = InputsResult.basePriceRobuxIconSize or "XSmall",
				iconStyle = InputsResult.basePriceRobuxIconStyle or Tokens.Color.Content.Muted
			}
		end
		local OwnedCount = nil
		
		if IsNotPendingReceiptsCountTextMatch then
			local OwnedCountTag = InputsResult.ownedCountTag
			local OwnedCountTag1 = if typeof(OwnedCountTag) == "string" and OwnedCountTag ~= "" then OwnedCountTag else "row align-y-center gap-xsmall auto-xy"
			local OwnedCountTextTag = InputsResult.ownedCountTextTag
			local config = {
				text = InputsResult.pendingReceiptsCountText,
				tag = OwnedCountTag1,
				textTag = if typeof(OwnedCountTextTag) == "string" and OwnedCountTextTag ~= "" then OwnedCountTextTag else "auto-xy text-body-medium content-muted"
			}
			local OwnedCountSeparatorText1 = nil
			
			if IsNotPriceTextMatch then
				local OwnedCountSeparatorText = InputsResult.ownedCountSeparatorText
				OwnedCountSeparatorText1 = if typeof(OwnedCountSeparatorText) == "string" and OwnedCountSeparatorText ~= "" then OwnedCountSeparatorText else "·"
			else
				OwnedCountSeparatorText1 = nil
			end
			config.separatorText = OwnedCountSeparatorText1
			local OwnedCountSeparatorTag = InputsResult.ownedCountSeparatorTag
			config.separatorTag = if typeof(OwnedCountSeparatorTag) == "string" and OwnedCountSeparatorTag ~= "" then OwnedCountSeparatorTag else "auto-xy text-body-medium content-default"
			OwnedCount = config
		end
		local Tag = InputsResult.tag
		local config1 = {
			tag = if typeof(Tag) == "string" and Tag ~= "" then Tag else "col fill auto-xy",
			layoutOrder = InputsResult.layoutOrder,
			title = Title1
		}
		local PriceRowTag1 = nil
		
		if IsNotPriceTextMatch or IsNotPendingReceiptsCountTextMatch then
			local PriceRowTag = InputsResult.priceRowTag
			PriceRowTag1 = if typeof(PriceRowTag) == "string" and PriceRowTag ~= "" then PriceRowTag else "row align-y-center gap-small auto-xy"
		else
			PriceRowTag1 = nil
		end
		config1.priceRowTag = PriceRowTag1
		config1.price = Price
		config1.basePrice = BasePrice
		config1.ownedCount = OwnedCount
		
		return config1
	end
	
	local Config = nil
	local LazyTooltipModule, LazyTooltipModule2 = CreateLazyTooltipModule(p1, function(p2)
		-- upvalues: p1 (copy), GetLocalizationStoreFunction (upval), Config (ref)
		local PendingReceiptsTooltipText = p1.inputs(p2).pendingReceiptsTooltipText
		local config = {
			title = "",
			side = "Top",
			text = if IsNotPendingReceiptsTooltipTextMatch then PendingReceiptsTooltipText else GetLocalizationStoreFunction().getText("Purchasing.PurchaseDialog.Message.PendingDeveloperProductOnHome")(p2),
			anchorRef = Config
		}
		local IsNotPendingReceiptsTooltipTextMatch: boolean = typeof(PendingReceiptsTooltipText) == "string" and PendingReceiptsTooltipText ~= ""
		
		return config
	end)
	local v1 = nil
	
	return {
		content = content,
		ownedCountTooltip = function(p2)
			-- upvalues: p1 (copy), LazyTooltipModule (copy)
			local PendingReceiptsCountText = p1.inputs(p2).pendingReceiptsCountText
			local IsNotPendingReceiptsCountTextMatch: boolean = typeof(PendingReceiptsCountText) == "string" and PendingReceiptsCountText ~= ""
			
			return if IsNotPendingReceiptsCountTextMatch then LazyTooltipModule(p2) else nil
		end,
		onOwnedCountAnchorRef = function(Current)
			-- upvalues: Config (ref), p1 (copy), LazyTooltipModule (copy), LazyTooltipModule2 (copy), v1 (ref)
			local AnchorRef = Config
			
			if AnchorRef == nil then
				if Current == nil then return end
				Config = { current = Current }
				p1.whileAttached(function(p2)
					-- upvalues: LazyTooltipModule (upval), LazyTooltipModule2 (upval), v1 (upval), Config (upval)
					local Connection = nil
					
					local function _()
						-- upvalues: Connection (ref)
						if Connection ~= nil then
							Connection:Disconnect()
							Connection = nil
						end
					end
					
					local function follow(Current)
						-- upvalues: Connection (ref), LazyTooltipModule (upval), LazyTooltipModule2 (upval)
						if Connection ~= nil then
							Connection:Disconnect()
							Connection = nil
						end
						if Current == nil or LazyTooltipModule(false) ~= nil then return end
						if Current.GuiState == Enum.GuiState.Hover then
							LazyTooltipModule2("hover")
							
							return
						else
							Connection = Current:GetPropertyChangedSignal("GuiState"):Connect(function()
								-- upvalues: Current (copy), Connection (upval), LazyTooltipModule2 (upval)
								if Current.GuiState == Enum.GuiState.Hover then
									if Connection ~= nil then
										Connection:Disconnect()
										Connection = nil
									end
									LazyTooltipModule2("hover")
								end
							end)
						end
					end
					
					v1 = follow
					follow(Config.current)
					p2.onDispose(function()
						-- upvalues: v1 (upval), Connection (ref)
						v1 = nil
						
						if Connection ~= nil then
							Connection:Disconnect()
							Connection = nil
						end
					end)
				end)
			else
				AnchorRef.current = Current
				local Callback: (any) -> () = v1
				
				if Callback ~= nil then
					Callback(Current)
				end
			end
			if Current == nil then
				LazyTooltipModule2("unmount")
			end
		end,
		onOwnedCountActivated = function()
			-- upvalues: LazyTooltipModule2 (copy)
			LazyTooltipModule2("toggle", nil)
		end
	}
end