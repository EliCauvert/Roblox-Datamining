-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)

local function formatCurrencyAmountStr(CurrencySymbol, Amount): string --[[ Line: 10 | Recovered 1 call inlined by the compiler ]]
	return CurrencySymbol .. string.format("%.2f", Amount)
end

local function warnParseFailure(p1, Text) --[[ Line: 14 | Recovered 5 calls inlined by the compiler ]]
	warn("[Shop] toRobuxPackageItem failed (" .. Text .. ") id=" .. tostring(p1.id))
end

local function parseBonusItem(p1) --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	local BonusItem = p1.bonusItem
	
	if BonusItem == nil then
		return nil
	elseif BonusItem.type == "GamePass" then
		return BonusItem
	else
		warn("[Shop] toRobuxPackageItem ignored bonusItem with invalid type=" .. tostring(BonusItem.type) .. " id=" .. tostring(p1.id))
		
		return nil
	end
end

return {
	toRobuxPackageItem = function(p1)
		-- upvalues: ConstantsModule (copy), parseBonusItem (copy), warnParseFailure (copy), formatCurrencyAmountStr (copy)
		if p1.type ~= "Robux" then
			return nil
		end
		local Info = p1.info
		
		if Info == nil then
			warnParseFailure(p1, "missing info")
			
			return nil
		end
		local Robux = Info.robux
		local ProductId = Info.productId
		local ProviderProductId = Info.providerProductId
		local Price = Info.price
		
		if typeof(Robux) ~= "number" or typeof(ProductId) ~= "number" then
			warnParseFailure(p1, "invalid robux or productId")
			
			return nil
		end
		if typeof(ProviderProductId) ~= "string" or ProviderProductId == "" then
			warnParseFailure(p1, "missing providerProductId")
			
			return nil
		end
		if Price == nil or typeof(Price.amount) ~= "number" then
			warnParseFailure(p1, "missing price.amount")
			
			return nil
		end
		local Currency = Price.currency
		
		if Currency == nil or typeof(Currency.currencySymbol) ~= "string" or Currency.currencySymbol == "" then
			warnParseFailure(p1, "missing price.currency.currencySymbol")
			
			return nil
		end
		local Data = {
			id = tostring(p1.id),
			robuxAmount = Robux,
			currencyAmountStr = formatCurrencyAmountStr(Currency.currencySymbol, Price.amount),
			robuxImage = ConstantsModule.ROBUX_PACKAGE_IMAGE,
			productId = ProductId,
			mobileProductId = ProviderProductId
		}
		local ParseBonusItemResult = parseBonusItem(p1)
		Data.bonusItem = ParseBonusItemResult
		
		return Data
	end
}