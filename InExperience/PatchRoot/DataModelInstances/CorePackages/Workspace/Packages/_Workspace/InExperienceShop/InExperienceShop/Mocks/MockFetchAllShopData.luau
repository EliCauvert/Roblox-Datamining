-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local _ = require(InExperienceShop.Parent.Promise)
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local BuildShopDataFromWidgetsModule = require(InExperienceShop.Api.buildShopDataFromWidgets)
local FetchRobuxWidgetsAfterPurchaseModule = require(InExperienceShop.Api.fetchRobuxWidgetsAfterPurchase)
local MultiGetProductInfoModule = require(InExperienceShop.Api.multiGetProductInfo)
local MockShopItemIdsModule = require(InExperienceShop.Mocks.MockShopItemIds)
local MockMultiGetProductInfoModule = require(InExperienceShop.Mocks.MockMultiGetProductInfo)
local FFlagShopUseMockMultiGetProductInfoModule = require(InExperienceShop.Flags.FFlagShopUseMockMultiGetProductInfo)

return {
	fetchAllShopData = function(p1)
		-- upvalues: MockShopItemIdsModule (copy), BuildShopDataFromWidgetsModule (copy), FFlagShopUseMockMultiGetProductInfoModule (copy), MockMultiGetProductInfoModule (copy), MultiGetProductInfoModule (copy)
		local v1 = if p1 == nil then 0.5 else p1
		
		return MockShopItemIdsModule.getShopItemIds(v1):andThen(function(Result)
			-- upvalues: BuildShopDataFromWidgetsModule (upval), FFlagShopUseMockMultiGetProductInfoModule (upval), MockMultiGetProductInfoModule (upval), v1 (copy), MultiGetProductInfoModule (upval)
			return BuildShopDataFromWidgetsModule(Result, function(p2)
				-- upvalues: FFlagShopUseMockMultiGetProductInfoModule (upval), MockMultiGetProductInfoModule (upval), v1 (upval), MultiGetProductInfoModule (upval)
				if FFlagShopUseMockMultiGetProductInfoModule then
					return MockMultiGetProductInfoModule.multiGetProductInfo(p2, v1)
				else
					return MultiGetProductInfoModule(p2)
				end
			end)
		end)
	end,
	fetchShopWidgetsOnly = function(p1)
		-- upvalues: MockShopItemIdsModule (copy), BuildShopDataFromWidgetsModule (copy)
		return MockShopItemIdsModule.getShopItemIds(if p1 == nil then 0.5 else p1):andThen(function(Result)
			-- upvalues: BuildShopDataFromWidgetsModule (upval)
			return BuildShopDataFromWidgetsModule(Result, nil)
		end)
	end,
	fetchRobuxWidgetsAfterPurchase = function(p1)
		-- upvalues: MockShopItemIdsModule (copy), ConstantsModule (copy), FetchRobuxWidgetsAfterPurchaseModule (copy), FFlagShopUseMockMultiGetProductInfoModule (copy), MockMultiGetProductInfoModule (copy), MultiGetProductInfoModule (copy)
		local v1 = if p1 == nil then 0.5 else p1
		
		return MockShopItemIdsModule.getShopItemIds(v1):andThen(function(Result)
			-- upvalues: ConstantsModule (upval), FetchRobuxWidgetsAfterPurchaseModule (upval), FFlagShopUseMockMultiGetProductInfoModule (upval), MockMultiGetProductInfoModule (upval), v1 (copy), MultiGetProductInfoModule (upval)
			local Category = nil
			
			for _, Category1 in ipairs(Result.categories) do
				if Category1.name == ConstantsModule.ROBUX_CATEGORY_NAME then
					Category = Category1
					break
				end
			end
			return FetchRobuxWidgetsAfterPurchaseModule.buildFromWidgetResponse({ category = Category }, function(p2)
				-- upvalues: FFlagShopUseMockMultiGetProductInfoModule (upval), MockMultiGetProductInfoModule (upval), v1 (upval), MultiGetProductInfoModule (upval)
				if FFlagShopUseMockMultiGetProductInfoModule then
					return MockMultiGetProductInfoModule.multiGetProductInfo(p2, v1)
				else
					return MultiGetProductInfoModule(p2)
				end
			end)
		end)
	end
}