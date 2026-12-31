local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(Parent.Foundation)
local _ = require(ProfilePlatform.Common.Types)
local InspectAvatarUtilsModule = require(script.Parent.Parent.InspectAvatarUtils)
local _ = require(script.Parent.CalloutScoring)
local GetPriceLineContentModule = require(Parent.AvatarExperienceInspectAndBuy.getPriceLineContent)
local IsItemPurchasableFunction = InspectAvatarUtilsModule.isItemPurchasable
local GetPriceStatusFunction = InspectAvatarUtilsModule.getPriceStatus
local PriceStatusEnum = InspectAvatarUtilsModule.PriceStatusEnum

return {
	getStatusKind = function(p1): string
		-- upvalues: GetPriceStatusFunction (copy), PriceStatusEnum (copy), IsItemPurchasableFunction (copy)
		local PriceStatus = GetPriceStatusFunction(p1)
		
		return if p1.isOwned or PriceStatus == PriceStatusEnum.Owned then "owned" elseif IsItemPurchasableFunction(p1) then if PriceStatus == PriceStatusEnum.PurchaseFromResale then "resale" else "purchasable" else "unavailable"
	end,
	getCurrentPriceLine = function(p1, p2, p3)
		-- upvalues: GetPriceLineContentModule (copy)
		local PriceLineContentModule = GetPriceLineContentModule(p1, p2, p3, { isShopContext = true })
		
		if not PriceLineContentModule then
			return nil
		end
		local PriceLineContentModuleEntry = nil
		for i = #PriceLineContentModule, 1, -1 do
			PriceLineContentModuleEntry = PriceLineContentModule[i]
			
			if not PriceLineContentModuleEntry.strikethrough then
				if PriceLineContentModuleEntry.type == "price" then
					return {
						type = "price",
						price = PriceLineContentModuleEntry.price,
						colorStyle = PriceLineContentModuleEntry.colorStyle
					}
				end
				if PriceLineContentModuleEntry.type == "text" then
					return {
						type = "text",
						text = PriceLineContentModuleEntry.text,
						colorStyle = PriceLineContentModuleEntry.colorStyle
					}
				end
			end
		end
		return nil
	end
}