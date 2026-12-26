-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ContentProvider = game:GetService("ContentProvider")
local GuiService = game:GetService("GuiService")
local Base64Module = require(PurchasePrompt.Utils.Base64)
local PurchaseFlowModule = require(PurchasePrompt.Enums.PurchaseFlow)
local ConstantsModule = require(PurchasePrompt.Misc.Constants)
local MarketplaceService = game:GetService("MarketplaceService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local PlatformService = nil
pcall(function()
	-- upvalues: PlatformService (ref)
	PlatformService = game:GetService("PlatformService")
end)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFStringVNGWebshopUrlFunction = SharedFlagsModule.GetFStringVNGWebshopUrl

local function isInExperienceBuyRobuxRoutingEnabled() --[[ Line: 21 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: SharedFlagsModule (copy)
	return SharedFlagsModule.FFlagEnableBuyRobuxNewRouting and SharedFlagsModule.FFlagEnableBuyRobuxNewRoutingInExperience
end

local UrlBuilder = require(Parent.PurchasePromptDeps).UrlBuilder.UrlBuilder
local Replaced = string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www.")

local function addContextToUrl(Text: string, List): string
	for i, Value in List do
		if Value then
			if Text:find("?") then
				Text ..= ("&%s=%s"):format(i, Value)
			else
				Text ..= ("?%s=%s"):format(i, Value)
			end
		end
	end
	return Text
end

return {
	new = function()
		-- upvalues: PurchaseFlowModule (copy), GuiService (copy), Replaced (copy), SharedFlagsModule (copy), Parent (copy), addContextToUrl (copy), Base64Module (copy), UrlBuilder (copy), HttpService (copy), ConstantsModule (copy), BrowserService (copy), MarketplaceService (copy), PlatformService (ref), GetFStringVNGWebshopUrlFunction (copy), isInExperienceBuyRobuxRoutingEnabled (copy)
		local T = {}
		setmetatable(T, {
			__tostring = function(): string
				return "Service(PlatformInterface)"
			end
		})
		
		function T.startRobuxUpsellWebByFlow(LargeRobuxUpsell, ProductId)
			-- upvalues: PurchaseFlowModule (upval), GuiService (upval), Replaced (upval), SharedFlagsModule (upval), Parent (upval), isInExperienceBuyRobuxRoutingEnabled (upval)
			if LargeRobuxUpsell == PurchaseFlowModule.RobuxUpsellV2 or LargeRobuxUpsell == PurchaseFlowModule.LargeRobuxUpsell then
				GuiService:OpenBrowserWindow(("%supgrades/paymentmethods?ap=%s"):format(Replaced, ProductId))
				
				return
			end
			if isInExperienceBuyRobuxRoutingEnabled() then
				require(Parent.BuyRobuxInExperience).openBuyRobux({ productId = ProductId }, function(Url)
					-- upvalues: GuiService (upval)
					GuiService:OpenBrowserWindow(Url)
				end, "PurchasePrompt.startRobuxUpsellWebByFlow")
			else
				GuiService:OpenBrowserWindow(("%sUpgrades/Robux.aspx?product_id=%s"):format(Replaced, ProductId))
			end
		end
		
		function T.startRobuxUpsellWebByFlowWithContext(p1, LargeRobuxUpsell, ProductId)
			-- upvalues: PurchaseFlowModule (upval), SharedFlagsModule (upval), Parent (upval), GuiService (upval), Replaced (upval), addContextToUrl (upval), isInExperienceBuyRobuxRoutingEnabled (upval)
			local IsLargeRobuxUpsellMatch: boolean = LargeRobuxUpsell == PurchaseFlowModule.RobuxUpsellV2 or LargeRobuxUpsell == PurchaseFlowModule.LargeRobuxUpsell
			
			if isInExperienceBuyRobuxRoutingEnabled() and not IsLargeRobuxUpsellMatch then
				require(Parent.BuyRobuxInExperience).openBuyRobux({ productId = ProductId, analyticId = p1.analyticId }, function(Url)
					-- upvalues: GuiService (upval)
					GuiService:OpenBrowserWindow(Url)
				end, "PurchasePrompt.startRobuxUpsellWebByFlowWithContext")
			else
				GuiService:OpenBrowserWindow((addContextToUrl(if IsLargeRobuxUpsellMatch then ("%supgrades/paymentmethods?ap=%s"):format(Replaced, ProductId) else ("%sUpgrades/Robux.aspx?product_id=%s"):format(Replaced, ProductId), p1)))
			end
		end
		
		function T.openSecuritySettings(p1)
			-- upvalues: Base64Module (upval), Replaced (upval), GuiService (upval)
			if p1 then
				GuiService:OpenBrowserWindow((("%smy/account?challenge=%s#!/security"):format(Replaced, (Base64Module.Encode(p1)))))
			else
				GuiService:OpenBrowserWindow((("%smy/account#!/security"):format(Replaced)))
			end
		end
		
		function T.openTermsOfUse()
			-- upvalues: UrlBuilder (upval), GuiService (upval)
			GuiService:OpenBrowserWindow((UrlBuilder.static.about.terms()))
		end
		
		function T.openTermsOfUseDMCCA()
			-- upvalues: HttpService (upval), ConstantsModule (upval), BrowserService (upval)
			BrowserService:SendCommand((HttpService:JSONEncode({
				command = "open",
				url = ConstantsModule.TermsOfUse.DMCCAUrl
			})))
		end
		
		function T.openRobuxStore()
			-- upvalues: SharedFlagsModule (upval), Parent (upval), GuiService (upval), Replaced (upval), isInExperienceBuyRobuxRoutingEnabled (upval)
			if isInExperienceBuyRobuxRoutingEnabled() then
				require(Parent.BuyRobuxInExperience).openBuyRobux({}, function(Url)
					-- upvalues: GuiService (upval)
					GuiService:OpenBrowserWindow(Url)
				end, "PurchasePrompt.openRobuxStore")
			else
				GuiService:OpenBrowserWindow(("%sUpgrades/Robux.aspx"):format(Replaced))
			end
		end
		
		function T.openRobuxStoreWithContext(p1, ProductId)
			-- upvalues: SharedFlagsModule (upval), Parent (upval), GuiService (upval), Replaced (upval), addContextToUrl (upval), isInExperienceBuyRobuxRoutingEnabled (upval)
			if isInExperienceBuyRobuxRoutingEnabled() then
				require(Parent.BuyRobuxInExperience).openBuyRobux({ productId = ProductId, analyticId = p1.analyticId }, function(Url)
					-- upvalues: GuiService (upval)
					GuiService:OpenBrowserWindow(Url)
				end, "PurchasePrompt.openRobuxStoreWithContext")
				
				return
			end
			local SUpgradesName: string = ("%sUpgrades/Robux.aspx"):format(Replaced)
			
			if ProductId then
				SUpgradesName ..= ("?product_id=%s"):format(ProductId)
			end
			GuiService:OpenBrowserWindow((addContextToUrl(SUpgradesName, p1)))
		end
		
		function T.openPaymentsPageWithContext(p1, p2)
			-- upvalues: Replaced (upval), addContextToUrl (upval), GuiService (upval)
			GuiService:OpenBrowserWindow((addContextToUrl(("%supgrades/paymentmethods?ap=%s"):format(Replaced, p2), p1)))
		end
		
		function T.promptNativePurchaseWithLocalPlayer(ProductId)
			-- upvalues: MarketplaceService (upval)
			return MarketplaceService:PromptNativePurchaseWithLocalPlayer(ProductId)
		end
		
		function T.promptNativePurchase(Player, ProductId)
			-- upvalues: MarketplaceService (upval)
			return MarketplaceService:PromptNativePurchase(Player, ProductId)
		end
		
		function T.beginPlatformStorePurchase(p1)
			-- upvalues: PlatformService (upval)
			return PlatformService:BeginPlatformStorePurchase(p1)
		end
		
		function T.openVngStore(Url)
			-- upvalues: GetFStringVNGWebshopUrlFunction (upval), GuiService (upval)
			if not Url or Url == "" then
				Url = GetFStringVNGWebshopUrlFunction()
			end
			GuiService:OpenBrowserWindow(Url)
		end
		
		return T
	end
}