-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local _ = require(Parent.Utils.getPaymentPlatform)
local GetFFlagEnableLuobuInGameUpsellModule = require(Parent.Flags.GetFFlagEnableLuobuInGameUpsell)
local GetFFlagUsePlatformNameForUnknownModule = require(Parent.Flags.GetFFlagUsePlatformNameForUnknown)
local GetFFlagEnableQuestIAPAnalyticsModule = require(Parent.Flags.GetFFlagEnableQuestIAPAnalytics)

return {
	new = function()
		-- upvalues: UserInputService (copy), GetFFlagUsePlatformNameForUnknownModule (copy), HttpService (copy), GetFFlagEnableQuestIAPAnalyticsModule (copy), GetFFlagEnableLuobuInGameUpsellModule (copy), RunService (copy), RbxAnalyticsService (copy), MarketplaceService (copy), Players (copy)
		local T = {}
		setmetatable(T, {
			__tostring = function(): string
				return "Service(Analytics)"
			end
		})
		
		local function GetPlatformString(): string
			-- upvalues: UserInputService (upval), GetFFlagUsePlatformNameForUnknownModule (upval), HttpService (upval), GetFFlagEnableQuestIAPAnalyticsModule (upval), GetFFlagEnableLuobuInGameUpsellModule (upval)
			local Platform = UserInputService:GetPlatform()
			local Text: string = if GetFFlagUsePlatformNameForUnknownModule() then tostring(Platform) else "UNKNOWN"
			
			if Platform == Enum.Platform.Windows then
				Text = "Windows"
			elseif Platform == Enum.Platform.OSX then
				Text = "OSX"
			elseif Platform == Enum.Platform.IOS then
				Text = "IOS"
			elseif Platform == Enum.Platform.Android then
				local UserAgent: string = HttpService:GetUserAgent()
				Text = if string.find(UserAgent, "AmazonAppStore") then "Amazon" else "Android"
				
				if GetFFlagEnableQuestIAPAnalyticsModule() and string.find(UserAgent, "OculusQuest3Store") then
					Text = "Quest"
				end
			elseif Platform == Enum.Platform.XBoxOne then
				Text = "XBoxOne"
			elseif Platform == Enum.Platform.UWP then
				Text = "UWP"
			elseif Platform == Enum.Platform.PS4 then
				Text = "PlayStation"
			end
			if GetFFlagEnableLuobuInGameUpsellModule() then
				Text += "-Luobu"
			end
			return Text
		end
		
		local function ReportPlatformCounter(Text)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter(Text .. GetPlatformString())
			end
		end
		
		function T.sendCounter(CounterName)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter(CounterName)
			end
		end
		
		local function ReportEvent(EventName, p1) --[[ Line: 79 | Recovered 14 calls inlined by the compiler ]]
			-- upvalues: RunService (upval), RbxAnalyticsService (upval)
			if not RunService:IsStudio() then
				RbxAnalyticsService:SetRBXEvent("client", "InGamePrompt", EventName, p1 or {})
			end
		end
		
		function T.signalEvent(EventName, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval)
			if not RunService:IsStudio() then
				RbxAnalyticsService:SetRBXEvent("client", "InGamePrompt", EventName, p1 or {})
			end
		end
		
		function T.reportRobuxUpsellStarted()
			-- upvalues: MarketplaceService (upval)
			return MarketplaceService:ReportRobuxUpsellStarted()
		end
		
		function T.signalPurchaseSuccess(AssetId, InfoType, RobuxAmount, p1)
			-- upvalues: MarketplaceService (upval), Players (upval)
			if InfoType == Enum.InfoType.Product then
				MarketplaceService:SignalClientPurchaseSuccess(p1.receipt, Players.LocalPlayer.UserId, AssetId)
			else
				MarketplaceService:ReportAssetSale(AssetId, RobuxAmount)
			end
		end
		
		function T.signalAdultLegalTextShown()
			-- upvalues: RbxAnalyticsService (upval)
			RbxAnalyticsService:SetRBXEvent("client", "InGamePrompt", "AdultLegalTextShown", { gameID = game.GameId })
		end
		
		function T.signalFailedPurchasePostUpsell()
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("FailedBalanceCheckPostUpsell" .. GetPlatformString())
			end
		end
		
		function T.signalProductPurchaseShown(ProductId, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = tostring(p1)
			}
			ReportEvent("ProductPurchaseShown", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("ProductPurchaseShown" .. GetPlatformString())
			end
		end
		
		function T.signalProductPurchaseUpsellShown(ProductId, p1, IapProductId)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = tostring(p1),
				iapProductId = IapProductId
			}
			ReportEvent("ProductPurchaseUpsellShown", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("ProductPurchaseUpsellShown" .. GetPlatformString())
			end
		end
		
		function T.signalProductPurchaseConfirmed(ProductId, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = tostring(p1)
			}
			ReportEvent("ProductPurchaseConfirmed", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("ProductPurchaseConfirmed" .. GetPlatformString())
			end
		end
		
		function T.signalProductPurchaseUpsellConfirmed(ProductId, p1, IapProductId)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = tostring(p1),
				iapProductId = IapProductId
			}
			ReportEvent("ProductPurchaseUpsellConfirmed", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("ProductPurchaseUpsellConfirmed" .. GetPlatformString())
			end
		end
		
		function T.signalScaryModalShown(ProductId, RequestType, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType,
				iapProductId = p1 or ""
			}
			ReportEvent("ScaryModalShown", Data)
			local Text = "ScaryModalShown" .. RequestType
			
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter(Text .. GetPlatformString())
			end
		end
		
		function T.signalScaryModalConfirmed(ProductId, RequestType, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType,
				iapProductId = p1 or ""
			}
			ReportEvent("ScaryModalConfirmed", Data)
			local Text = "ScaryModalConfirmed" .. RequestType
			
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter(Text .. GetPlatformString())
			end
		end
		
		function T.signalScaryModalCanceled(ProductId, RequestType, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType,
				iapProductId = p1 or ""
			}
			ReportEvent("ScaryModalCanceled", Data)
			local Text = "ScaryModalCanceled" .. RequestType
			
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter(Text .. GetPlatformString())
			end
		end
		
		function T.signalXboxInGamePurchaseCanceled(ProductId, RequestType, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType,
				iapProductId = p1 or ""
			}
			ReportEvent("XboxPaymentsInGamePurchaseCanceled", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("XboxPaymentsInGamePurchaseCanceled")
			end
		end
		
		function T.signalXboxInGamePurchaseSuccess(ProductId, RequestType, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType,
				iapProductId = p1 or ""
			}
			ReportEvent("XboxPaymentsInGamePurchaseSuccess", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("XboxPaymentsInGamePurchaseSuccess")
			end
		end
		
		function T.signalXboxInGamePurchaseFailure(ProductId, RequestType, p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType,
				iapProductId = p1 or ""
			}
			ReportEvent("XboxPaymentsInGamePurchaseFailure", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("XboxPaymentsInGamePurchaseFailure")
			end
		end
		
		function T.signalTwoSVSettingsErrorShown(ProductId, RequestType)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType
			}
			ReportEvent("2SVSettingsErrorShown", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("2SVSettingsErrorShown" .. GetPlatformString())
			end
		end
		
		function T.signalTwoSVSettingsErrorConfirmed(ProductId, RequestType)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = {
				gameID = game.GameId,
				productId = ProductId,
				requestType = RequestType
			}
			ReportEvent("2SVSettingsErrorConfirmed", Data)
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("2SVSettingsErrorConfirmed" .. GetPlatformString())
			end
		end
		
		function T.signalRobuxUpsellInGameIXP(p1)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local T = {}
			ReportEvent("RobuxUpsellInGameIXP", T)
			if p1 then
				if RunService:IsStudio() then return end
				RbxAnalyticsService:ReportCounter("RobuxUpsellInGameIXP" .. GetPlatformString())
			end
		end
		
		function T.signalAvatarCreationPurchaseSubmit()
			-- upvalues: RbxAnalyticsService (upval), RunService (upval), GetPlatformString (copy)
			RbxAnalyticsService:SetRBXEvent("client", "InGamePrompt", "AvatarCreationPurchaseSubmit", { gameID = game.GameId })
			
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter("AvatarCreationPurchaseSubmit" .. GetPlatformString())
			end
		end
		
		function T.signalUserSettingEligibilityModal(RequestType)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval), GetPlatformString (copy), ReportEvent (copy)
			local Data = { gameID = game.GameId, requestType = RequestType }
			ReportEvent("UserSettingEligibilityModalShown", Data)
			local Text = "UserSettingEligibilityModalShown" .. RequestType
			
			if not RunService:IsStudio() then
				RbxAnalyticsService:ReportCounter(Text .. GetPlatformString())
			end
		end
		
		function T.signalEconomicRestrictionError(ViolationType, TimeoutMinutes)
			-- upvalues: RunService (upval), RbxAnalyticsService (upval)
			local Data = {
				gameID = game.GameId,
				violationType = ViolationType,
				timeoutMinutes = TimeoutMinutes
			}
			
			if not RunService:IsStudio() then
				RbxAnalyticsService:SetRBXEvent("client", "InGamePrompt", "EconomicRestrictionErrorShown", Data or {})
			end
		end
		
		return T
	end
}