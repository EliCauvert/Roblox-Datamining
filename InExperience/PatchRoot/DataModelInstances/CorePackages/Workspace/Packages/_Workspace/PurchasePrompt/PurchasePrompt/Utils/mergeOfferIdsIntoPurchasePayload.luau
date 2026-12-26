-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local HttpService = game:GetService("HttpService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local _ = require(PurchasePrompt.types)
local FFlagEnableNotificationsBuyModalSurface = require(Parent.SharedFlags).FFlagEnableNotificationsBuyModalSurface

local function appendDiscountsToObjectText(Text: string, Discounts): string?
	-- upvalues: HttpService (copy)
	local Match: string? = string.match(Text, "^%s*({.*)}%s*$")
	
	if Match == nil then
		return nil
	end
	local Success, Result = pcall(HttpService.JSONEncode, HttpService, Discounts)
	
	if Success and type(Result) == "string" then
		local HasMatch = string.match(Match, "^{%s*$") ~= nil
		
		return Match .. (if HasMatch then "" else ",") .. "\"discounts\":" .. Result .. "}"
	else
		return nil
	end
end

return function(p1, p2)
	-- upvalues: HttpService (copy), FFlagEnableNotificationsBuyModalSurface (copy), appendDiscountsToObjectText (copy)
	if p2 == nil or p2.Offers == nil then
		return p1
	end
	local Discounts = {}
	
	for _, Offer in p2.Offers do
		if type(Offer) == "table" and type(Offer.Id) == "string" and Offer.Id ~= "" then
			table.insert(Discounts, { source = "Offer", discountId = Offer.Id })
		end
	end
	if #Discounts == 0 then
		return p1
	end
	local T = nil
	if type(p1) == "string" and p1 ~= "" then
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1)
		
		if not Success or type(Result) ~= "table" then
			return p1
		end
		T = Result
		
		if FFlagEnableNotificationsBuyModalSurface and Result.discounts == nil then
			local AppendDiscountsToObjectTextResult = appendDiscountsToObjectText(p1, Discounts)
			
			if AppendDiscountsToObjectTextResult ~= nil then
				return AppendDiscountsToObjectTextResult
			end
		end
	else
		T = {}
	end
	T.discounts = Discounts
	local Success1, Result1 = pcall(HttpService.JSONEncode, HttpService, T)
	
	return if Success1 and type(Result1) == "string" then Result1 else p1
end