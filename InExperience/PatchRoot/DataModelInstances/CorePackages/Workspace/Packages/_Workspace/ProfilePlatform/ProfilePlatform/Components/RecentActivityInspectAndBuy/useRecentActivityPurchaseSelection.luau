-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local _ = require(ProfilePlatform.Common.Types)
local InspectAvatarUtilsModule = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarUtils)
local _ = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local FFlagProfileUnifiedPurchaseLoggingModule = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local IsItemPurchasableFunction = InspectAvatarUtilsModule.isItemPurchasable
local GetPriceStatusFunction = InspectAvatarUtilsModule.getPriceStatus
local PriceStatusEnum = InspectAvatarUtilsModule.PriceStatusEnum

return function(p1)
	-- upvalues: ReactModule (copy), IsItemPurchasableFunction (copy), DashModule (copy), FFlagProfileUnifiedPurchaseLoggingModule (copy), InspectAvatarUtilsModule (copy), GetPriceStatusFunction (copy), PriceStatusEnum (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseRefResult = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), IsItemPurchasableFunction (upval), UseRefResult (copy), UseStateResult2 (copy), DashModule (upval)
		if #p1 == 0 then return end
		local T = {}
		local Flag = false
		
		for _, Value in p1 do
			local Id = Value.id
			
			if IsItemPurchasableFunction(Value) and not UseRefResult.current[Id] then
				UseRefResult.current[Id] = true
				T[Id] = true
				Flag = true
			end
		end
		if Flag then
			UseStateResult2(function(p2)
				-- upvalues: DashModule (upval), T (copy)
				return DashModule.join(p2, T)
			end)
		end
	end, { p1 })
	
	return {
		selectedItems = UseStateResult,
		onToggleItem = ReactModule.useCallback(function(p2)
			-- upvalues: UseStateResult2 (copy), DashModule (upval)
			UseStateResult2(function(p3)
				-- upvalues: DashModule (upval), p2 (copy)
				return DashModule.join(p3, { [p2] = not p3[p2] })
			end)
		end, {}),
		purchaseData = ReactModule.useMemo(function()
			-- upvalues: FFlagProfileUnifiedPurchaseLoggingModule (upval), p1 (copy), UseStateResult (copy), IsItemPurchasableFunction (upval), InspectAvatarUtilsModule (upval), GetPriceStatusFunction (upval), PriceStatusEnum (upval)
			local LineItems = {}
			local T = if FFlagProfileUnifiedPurchaseLoggingModule then {} else nil
			local TotalPrice = 0
			local Count = 0
			
			for _, Value in p1 do
				if Value.id then
					local Id = Value.id
					
					if UseStateResult[Id] and IsItemPurchasableFunction(Value) then
						local EffectivePrice: number = InspectAvatarUtilsModule.getEffectivePrice(Value)
						table.insert(LineItems, {
							collectibleProductId = GetPriceStatusFunction(Value) == PriceStatusEnum.PurchaseFromResale and Value.collectibleItemDetails and Value.collectibleItemDetails.collectibleLowestAvailableResaleProductId or Value.collectibleProductId,
							agreedPriceRobux = EffectivePrice
						})
						
						if FFlagProfileUnifiedPurchaseLoggingModule and T then
							table.insert(T, {
								itemId = Id,
								itemType = Value.itemType,
								itemSubType = tonumber(Value.itemSubType),
								priceInRobux = EffectivePrice
							})
						end
						TotalPrice += EffectivePrice
						Count += 1
					end
				end
			end
			return {
				lineItems = LineItems,
				totalPrice = TotalPrice,
				count = Count,
				purchasedItems = T
			}
		end, { p1, UseStateResult })
	}
end