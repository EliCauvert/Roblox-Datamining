-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local DiscountType = require(PurchasePrompt.Parent.IAPExperience).DiscountType
local FFlagNormalizePriceDiscountAcceptLowercaseModule = require(PurchasePrompt.Flags.FFlagNormalizePriceDiscountAcceptLowercase)
local Set = {
	[DiscountType.BlackbirdSubscription] = true,
	[DiscountType.RobloxPlusSubscription] = true
}

local function isValidRawDiscount(p1): boolean
	-- upvalues: FFlagNormalizePriceDiscountAcceptLowercaseModule (copy)
	if type(p1) ~= "table" then
		return false
	end
	if FFlagNormalizePriceDiscountAcceptLowercaseModule then
		local Type = p1.Type or p1.type
		local AmountInRobux = p1.AmountInRobux or p1.amountInRobux
		local Percent = p1.Percent or p1.percent
		
		if type(Type) ~= "string" or Type == "" then
			return false
		elseif type(AmountInRobux) ~= "number" then
			return false
		elseif type(Percent) ~= "number" then
			return false
		end
	elseif type(p1.Type) ~= "string" or p1.Type == "" then
		return false
	elseif type(p1.AmountInRobux) ~= "number" then
		return false
	elseif type(p1.Percent) ~= "number" then
		return false
	end
	return true
end

return function(List)
	-- upvalues: isValidRawDiscount (copy), FFlagNormalizePriceDiscountAcceptLowercaseModule (copy), Set (copy), DiscountType (copy)
	if type(List) ~= "table" or #List == 0 then
		return {}
	end
	local List1 = {}
	
	for _, Value in ipairs(List) do
		if not isValidRawDiscount(Value) then
			return {}
		end
		if FFlagNormalizePriceDiscountAcceptLowercaseModule then
			local Type = Value.Type or Value.type
			table.insert(List1, {
				type = if Set[Type] then Type else DiscountType.Uncategorized,
				amountInRobux = Value.AmountInRobux or Value.amountInRobux,
				percent = Value.Percent or Value.percent,
				localizedDiscountAttribution = Value.LocalizedDiscountAttribution
			})
		else
			table.insert(List1, {
				type = if Set[Value.Type] then Value.Type else DiscountType.Uncategorized,
				amountInRobux = Value.AmountInRobux,
				percent = Value.Percent,
				localizedDiscountAttribution = Value.LocalizedDiscountAttribution
			})
		end
	end
	return List1
end