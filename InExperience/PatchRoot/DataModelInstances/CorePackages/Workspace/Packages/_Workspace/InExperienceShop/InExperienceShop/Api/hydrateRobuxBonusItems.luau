-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)
local _ = require(script.Parent.multiGetProductInfo)
local ShopItemMappingModule = require(script.Parent.shopItemMapping)
local MakeRequestKeyFunction = ShopItemMappingModule.makeRequestKey
local ToShopItemFunction = ShopItemMappingModule.toShopItem
local GamePass = Enum.InfoType.GamePass

return {
	appendBonusItemRequests = function(List, List1)
		-- upvalues: MakeRequestKeyFunction (copy), GamePass (copy)
		local T = {}
		
		for _, Value in ipairs(List) do
			T[MakeRequestKeyFunction(Value.id, Value.infoType)] = true
		end
		for _, Value1 in ipairs(List1) do
			local RobuxPackages = Value1.robuxPackages
			
			if RobuxPackages ~= nil then
				for _, RobuxPackage in RobuxPackages do
					local BonusItem = RobuxPackage.bonusItem
					
					if BonusItem ~= nil and BonusItem.type == "GamePass" then
						local RequestKey = MakeRequestKeyFunction(BonusItem.id, GamePass)
						
						if not T[RequestKey] then
							T[RequestKey] = true
							table.insert(List, { id = BonusItem.id, infoType = GamePass })
						end
					end
				end
			end
		end
		return List
	end,
	mergeBonusItemDetailsIntoSections = function(List, List1)
		-- upvalues: MakeRequestKeyFunction (copy), GamePass (copy), ToShopItemFunction (copy)
		local T = {}
		
		for _, Value in ipairs(List1) do
			T[MakeRequestKeyFunction(Value.request.id, Value.request.infoType)] = Value
		end
		local Buffer = table.create(#List)
		
		for i, Value1 in ipairs(List) do
			local RobuxPackages = Value1.robuxPackages
			
			if RobuxPackages == nil or #RobuxPackages == 0 then
				Buffer[i] = Value1
				continue
			end
			local RobuxPackages1 = nil
			
			for i1, RobuxPackage in ipairs(RobuxPackages) do
				local BonusItem = RobuxPackage.bonusItem
				
				if BonusItem ~= nil then
					local Entry = T[MakeRequestKeyFunction(BonusItem.id, GamePass)]
					
					if Entry ~= nil and Entry.ok then
						if RobuxPackages1 == nil then
							RobuxPackages1 = table.create(#RobuxPackages)
							
							for i2 = 1, i1 - 1 do
								RobuxPackages1[i2] = RobuxPackages[i2]
							end
						end
						RobuxPackages1[i1] = {
							id = RobuxPackage.id,
							robuxAmount = RobuxPackage.robuxAmount,
							currencyAmountStr = RobuxPackage.currencyAmountStr,
							robuxImage = RobuxPackage.robuxImage,
							productId = RobuxPackage.productId,
							mobileProductId = RobuxPackage.mobileProductId,
							bonusItem = RobuxPackage.bonusItem,
							bonusItemDetails = ToShopItemFunction(Entry.value, "GamePass", BonusItem.id),
							isPrimaryRobuxPackage = RobuxPackage.isPrimaryRobuxPackage
						}
					elseif RobuxPackages1 ~= nil then
						RobuxPackages1[i1] = RobuxPackage
					end
				elseif RobuxPackages1 ~= nil then
					RobuxPackages1[i1] = RobuxPackage
				end
			end
			if RobuxPackages1 == nil then
				Buffer[i] = Value1
			else
				for i3 = #RobuxPackages1 + 1, #RobuxPackages do
					RobuxPackages1[i3] = RobuxPackages[i3]
				end
				Buffer[i] = {
					id = Value1.id,
					name = Value1.name,
					items = Value1.items,
					categoryType = Value1.categoryType,
					stableCategoryId = Value1.stableCategoryId,
					categoryGroup = Value1.categoryGroup,
					paymentSessionId = Value1.paymentSessionId,
					bonusJwt = Value1.bonusJwt,
					robuxPackages = RobuxPackages1
				}
			end
		end
		return Buffer
	end
}