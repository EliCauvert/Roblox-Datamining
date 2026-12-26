-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("IAPExperience").Parent.React)
local Map = {
	["IAPExperience.PurchasePrompt.Label.BlackbirdDiscount"] = "Sit amet ({discountPercentage}% elit)",
	["IAPExperience.PurchasePrompt.Label.BlackbirdDiscountNoPercent"] = "Sit amet",
	["IAPExperience.PurchasePrompt.Label.GenericDiscount"] = "... ({discountPercentage}% elit)",
	["IAPExperience.PurchasePrompt.Label.GenericDiscountNoPercent"] = "...",
	["IAPExperience.PurchasePrompt.Label.BlackbirdSummary"] = "Lorem {robuxIcon} {savingsAmount} ipsum dolor",
	["IAPExperience.PurchasePrompt.Label.Subtotal"] = "Subtotal",
	["IAPExperience.PurchasePrompt.Label.SubtotalWithItemCount"] = "Subtotal ({itemCount} items)",
	["IAPExperience.PurchasePrompt.Label.Total"] = "Total"
}

return function(p1)
	-- upvalues: ReactModule (copy), Map (copy)
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), Map (upval)
		local T = {}
		
		for i, Value in pairs(p1) do
			local v1 = if typeof(Value) == "table" then Value[1] else Value
			local Entry = Map[v1] or v1
			
			if typeof(Value) == "table" then
				for i1, Value1 in pairs(Value) do
					if typeof(i1) == "string" then
						Entry = string.gsub(Entry, "{" .. i1 .. "}", function(): string
							-- upvalues: Value1 (copy)
							return (tostring(Value1))
						end)
					end
				end
			end
			T[i] = Entry
		end
		return T
	end, { p1 })
end