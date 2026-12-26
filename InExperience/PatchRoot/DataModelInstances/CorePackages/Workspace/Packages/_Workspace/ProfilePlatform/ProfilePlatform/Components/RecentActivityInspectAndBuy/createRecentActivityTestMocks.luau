-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local RoduxModule = require(Parent.Rodux)
local DialogConfig = {
	sheetRootProps = nil,
	dialogRootProps = nil,
	dialogTitleProps = nil,
	dialogActionsProps = nil
}

local function renderChildren(DialogRootProps)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", nil, DialogRootProps.children or DialogRootProps[ReactModule.Children])
end

local Map = {
	["Feature.Catalog.Label.BuyItems"] = "Buy Items",
	["Feature.Profile.Header.BuyWholeLook"] = "Buy whole look",
	["IAPExperience.PurchasePrompt.Header.BuyAvatar"] = "Buy avatar",
	["IAPExperience.PurchasePrompt.Action.Buy"] = "Buy",
	["IAPExperience.PurchasePrompt.Label.TotalPriceV2"] = "Total price",
	["IAPExperience.InsufficientRobux.Title.InsufficientRobux"] = "Not enough Robux",
	["IAPExperience.InsufficientRobux.Text.CurrentBalance"] = "Current balance",
	["IAPExperience.InsufficientRobux.Text.MissingRobux"] = "You need",
	["IAPExperience.InsufficientRobux.Action.BuyRobux"] = "Buy Robux"
}
local PriceStatus = {
	Owned = "Owned",
	Free = "Free",
	PurchaseFromRoblox = "PurchaseFromRoblox",
	PurchaseFromResale = "PurchaseFromResale",
	OffSale = "OffSale",
	SoldOut = "SoldOut",
	Unavailable = "Unavailable",
	InExperienceOnly = "InExperienceOnly",
	QuantityLimitReached = "QuantityLimitReached"
}

local function getPriceStatusInShop(TestItemInfo)
	-- upvalues: PriceStatus (copy)
	return if TestItemInfo then if TestItemInfo.isOwned then PriceStatus.Owned elseif TestItemInfo.isOffSale then PriceStatus.OffSale elseif TestItemInfo.collectibleItemDetails then PriceStatus.PurchaseFromResale elseif TestItemInfo.priceInRobux == 0 then PriceStatus.Free elseif TestItemInfo.priceInRobux then PriceStatus.PurchaseFromRoblox else PriceStatus.Unavailable else PriceStatus.Unavailable
end

return {
	captured = DialogConfig,
	resetCaptured = function()
		-- upvalues: DialogConfig (copy)
		DialogConfig.sheetRootProps = nil
		DialogConfig.dialogRootProps = nil
		DialogConfig.dialogTitleProps = nil
		DialogConfig.dialogActionsProps = nil
	end,
	createFoundationMock = function(p1)
		-- upvalues: DialogConfig (copy), renderChildren (copy), ReactModule (copy)
		return (setmetatable({
			Sheet = {
				Root = function(SheetRootProps)
					-- upvalues: DialogConfig (upval), renderChildren (upval)
					DialogConfig.sheetRootProps = SheetRootProps
					
					return renderChildren(SheetRootProps)
				end,
				Header = renderChildren,
				Content = renderChildren,
				Actions = renderChildren
			},
			Dialog = {
				Root = function(DialogRootProps)
					-- upvalues: DialogConfig (upval), renderChildren (upval)
					DialogConfig.dialogRootProps = DialogRootProps
					
					return renderChildren(DialogRootProps)
				end,
				Title = function(DialogTitleProps)
					-- upvalues: DialogConfig (upval), ReactModule (upval)
					DialogConfig.dialogTitleProps = DialogTitleProps
					
					return ReactModule.createElement("Frame")
				end,
				Content = renderChildren,
				Actions = function(DialogActionsProps)
					-- upvalues: DialogConfig (upval), ReactModule (upval)
					DialogConfig.dialogActionsProps = DialogActionsProps
					
					return ReactModule.createElement("Frame")
				end
			}
		}, { __index = p1 }))
	end,
	createLocalizationMock = function()
		-- upvalues: Map (copy)
		return {
			Hooks = {
				useLocalization = function(List)
					-- upvalues: Map (upval)
					local T = {}
					
					for i, Value in List do
						local v1 = if type(Value) == "table" then Value[1] else Value
						T[i] = Map[v1] or v1
					end
					return T
				end
			},
			NumberLocalization = {
				localize = function(p1, _): string
					return (tostring(p1))
				end
			}
		}
	end,
	createInspectAndBuyMock = function(p1)
		-- upvalues: getPriceStatusInShop (copy), PriceStatus (copy)
		return {
			Components = p1 or {},
			Utils = {
				getPriceStatusInShop = getPriceStatusInShop,
				getPriceLineContent = function(_, _, _)
					return {}
				end
			},
			Enums = { PriceStatus = PriceStatus },
			Constants = {
				AssetLocalizationKeys = {},
				BundleLocalizationKeys = {},
				PriceStatusLocalizationKeys = {}
			}
		}
	end,
	createMockStore = function()
		-- upvalues: RoduxModule (copy)
		return RoduxModule.Store.new(function()
			return {
				ScreenSize = Vector2.new(800, 600),
				TopBar = { statusBarHeight = 0 }
			}
		end, {}, { RoduxModule.thunkMiddleware })
	end,
	makeDisplayItem = function(List)
		local TestItemInfo = {
			id = "1",
			name = "Test Item",
			priceInRobux = 100,
			itemSubType = "8",
			isOwned = false,
			isOffSale = false,
			saleLocationType = "ShopAndAllExperiences",
			collectibleProductId = "product-1",
			itemType = "Asset",
			bundlePartsCount = 0,
			creator = { creatorName = "Creator", creatorHasVerifiedBadge = false },
			bundleAssetIds = {}
		}
		
		if List then
			for i, Value in List do
				TestItemInfo[i] = Value
			end
		end
		return TestItemInfo
	end,
	PriceStatus = PriceStatus
}