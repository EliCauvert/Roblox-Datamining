-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local function getSelectedRobuxPackage(p1) --[[ Line: 3 | Recovered 6 calls inlined by the compiler ]]
	return if p1.robuxUpsellSuggestions and p1.robuxUpsellSuggestions.products and p1.robuxUpsellSuggestions.selection then p1.robuxUpsellSuggestions.products[p1.robuxUpsellSuggestions.selection] else nil
end

return {
	getRobuxProductId = function(p1)
		-- upvalues: getSelectedRobuxPackage (copy)
		local SelectedRobuxPackage = getSelectedRobuxPackage(p1)
		
		return if SelectedRobuxPackage then SelectedRobuxPackage.providerId else nil
	end,
	getProductId = function(p1)
		-- upvalues: getSelectedRobuxPackage (copy)
		local SelectedRobuxPackage = getSelectedRobuxPackage(p1)
		
		return if SelectedRobuxPackage then SelectedRobuxPackage.productId else nil
	end,
	getProductName = function(p1)
		-- upvalues: getSelectedRobuxPackage (copy)
		local SelectedRobuxPackage = getSelectedRobuxPackage(p1)
		
		return if SelectedRobuxPackage then SelectedRobuxPackage.productName else nil
	end,
	getRobuxPurchaseAmount = function(p1)
		-- upvalues: getSelectedRobuxPackage (copy)
		local SelectedRobuxPackage = getSelectedRobuxPackage(p1)
		
		return if SelectedRobuxPackage then SelectedRobuxPackage.robuxAmount else nil
	end,
	getRobuxAmountBeforeBonus = function(p1)
		-- upvalues: getSelectedRobuxPackage (copy)
		local SelectedRobuxPackage = getSelectedRobuxPackage(p1)
		
		return if SelectedRobuxPackage then SelectedRobuxPackage.robuxAmountBeforeBonus else nil
	end,
	getPrice = function(p1)
		-- upvalues: getSelectedRobuxPackage (copy)
		local SelectedRobuxPackage = getSelectedRobuxPackage(p1)
		
		return if SelectedRobuxPackage then SelectedRobuxPackage.price else nil
	end
}