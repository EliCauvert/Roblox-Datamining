-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Roact = require(Parent.PurchasePromptDeps).Roact
local ErrorOccurredModule = require(PurchasePrompt.Actions.ErrorOccurred)
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local CompletePurchaseModule = require(PurchasePrompt.Thunks.completePurchase)
local InitiatePurchaseModule = require(PurchasePrompt.Thunks.initiatePurchase)
local InitiateBundlePurchaseModule = require(PurchasePrompt.Thunks.initiateBundlePurchase)
local InitiateSubscriptionPurchaseModule = require(PurchasePrompt.Thunks.initiateSubscriptionPurchase)
local ConnectToStoreModule = require(PurchasePrompt.connectToStore)
local ExternalEventConnectionModule = require(script.Parent.ExternalEventConnection)
local GetFFlagEnablePromptPurchaseRequestedV2Module = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2)
local GetFFlagEnablePromptPurchaseRequestedV2Take2Module = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2Take2)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local FFlagEnablePromptRobloxSubscriptionPurchaseBindingModule = require(PurchasePrompt.Flags.FFlagEnablePromptRobloxSubscriptionPurchaseBinding)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(PurchasePrompt.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local RobloxSubscriptionPurchaseAppModule = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceContext = RobloxSubscriptionPurchaseAppModule.SurfaceContext
local SurfaceName = RobloxSubscriptionPurchaseAppModule.SurfaceName

return (ConnectToStoreModule(nil, function(Callback)
	-- upvalues: Players (copy), InitiatePurchaseModule (copy), ErrorOccurredModule (copy), PurchaseErrorModule (copy), CompletePurchaseModule (copy), InitiateBundlePurchaseModule (copy), RobloxSubscriptionPurchaseAppModule (copy), SurfaceName (copy), SurfaceContext (copy), FFlagEnableUnifiedPurchaseFlowForDevSubs (copy), ProductTypeEnum (copy), InitiateSubscriptionPurchaseModule (copy), FFlagEnablePromptRobloxSubscriptionPurchaseBindingModule (copy)
	return {
		onPurchaseRequest = function(LocalPlayer, p1, p2, _)
			-- upvalues: Players (upval), Callback (copy), InitiatePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiatePurchaseModule(p1, Enum.InfoType.Asset, p2, false, "", ""))
			end
		end,
		onPurchaseRequestV2 = function(LocalPlayer, p1, p2, _, p3, p4)
			-- upvalues: Players (upval), Callback (copy), InitiatePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiatePurchaseModule(p1, Enum.InfoType.Asset, p2, false, p3, p4))
			end
		end,
		onRobloxPurchaseRequest = function(p1, p2)
			-- upvalues: Callback (copy), InitiatePurchaseModule (upval)
			Callback(InitiatePurchaseModule(p1, Enum.InfoType.Asset, p2, true))
		end,
		onProductPurchaseRequest = function(LocalPlayer, p1, p2, _)
			-- upvalues: Players (upval), Callback (copy), InitiatePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiatePurchaseModule(p1, Enum.InfoType.Product, p2))
			end
		end,
		onPurchaseGamePassRequest = function(LocalPlayer, p1)
			-- upvalues: Players (upval), Callback (copy), InitiatePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiatePurchaseModule(p1, Enum.InfoType.GamePass, false))
			end
		end,
		onServerPurchaseVerification = function(p1)
			-- upvalues: Callback (copy), ErrorOccurredModule (upval), PurchaseErrorModule (upval), Players (upval), CompletePurchaseModule (upval)
			if not p1 then
				Callback(ErrorOccurredModule(PurchaseErrorModule.UnknownFailure))
				
				return
			end
			local PlayerId = p1.playerId
			
			if PlayerId ~= nil then
				PlayerId = tonumber(p1.playerId)
			end
			if PlayerId == Players.LocalPlayer.UserId then
				Callback(CompletePurchaseModule())
			end
		end,
		onBundlePurchaseRequest = function(LocalPlayer, p1)
			-- upvalues: Players (upval), Callback (copy), InitiateBundlePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiateBundlePurchaseModule(p1))
			end
		end,
		onPremiumPurchaseRequest = function(LocalPlayer)
			-- upvalues: Players (upval), RobloxSubscriptionPurchaseAppModule (upval), SurfaceName (upval), SurfaceContext (upval)
			if LocalPlayer == Players.LocalPlayer then
				RobloxSubscriptionPurchaseAppModule.initiateRobloxSubscriptionPurchase({}, nil, nil, SurfaceName.PromptSubscriptionPurchase, SurfaceContext.InGame, { skipWaitingForPurchaseResult = true })
			end
		end,
		onPromptCollectiblesPurchaseRequest = function(LocalPlayer, p1, p2, p3, p4, p5, p6, p7)
			-- upvalues: Players (upval), Callback (copy), InitiatePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiatePurchaseModule(p1, Enum.InfoType.Asset, false, true, p6, p7, p2, p3, p4, p5))
			end
		end,
		onSubscriptionPurchaseRequest = function(p1)
			-- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (upval), Callback (copy), InitiatePurchaseModule (upval), ProductTypeEnum (upval), InitiateSubscriptionPurchaseModule (upval)
			if FFlagEnableUnifiedPurchaseFlowForDevSubs then
				Callback(InitiatePurchaseModule(p1, ProductTypeEnum.DeveloperSubscription))
			else
				Callback(InitiateSubscriptionPurchaseModule(p1))
			end
		end,
		onCollectibleBundlePurchaseRequest = function(LocalPlayer, p1, p2, p3, p4, p5, p6, p7)
			-- upvalues: Players (upval), Callback (copy), InitiateBundlePurchaseModule (upval)
			if LocalPlayer == Players.LocalPlayer then
				Callback(InitiateBundlePurchaseModule(p1, p6, p7, p2, p3, p4, p5))
			end
		end,
		onRobloxSubscriptionPurchaseRequest = function()
			-- upvalues: FFlagEnablePromptRobloxSubscriptionPurchaseBindingModule (upval), RobloxSubscriptionPurchaseAppModule (upval), SurfaceName (upval), SurfaceContext (upval)
			if FFlagEnablePromptRobloxSubscriptionPurchaseBindingModule then
				RobloxSubscriptionPurchaseAppModule.initiateRobloxSubscriptionPurchase({}, nil, nil, SurfaceName.PromptSubscriptionPurchase, SurfaceContext.InGame, { skipWaitingForPurchaseResult = true })
			end
		end,
		onVIPServerPurchaseRequest = function(_)
			-- upvalues: Callback (copy), InitiatePurchaseModule (upval), ProductTypeEnum (upval)
			Callback(InitiatePurchaseModule(game.GameId, ProductTypeEnum.VIPServer))
		end
	}
end)(function(p1)
	-- upvalues: MarketplaceService (copy), GetFFlagEnablePromptPurchaseRequestedV2Module (copy), GetFFlagEnablePromptPurchaseRequestedV2Take2Module (copy), Roact (copy), ExternalEventConnectionModule (copy), FFlagLuaAppsEnablePromptVIPServerPurchase (copy), FFlagEnablePromptRobloxSubscriptionPurchaseBindingModule (copy)
	local OnPurchaseRequest = p1.onPurchaseRequest
	local OnPurchaseRequestV2 = p1.onPurchaseRequestV2
	local OnProductPurchaseRequest = p1.onProductPurchaseRequest
	local OnPurchaseGamePassRequest = p1.onPurchaseGamePassRequest
	local OnServerPurchaseVerification = p1.onServerPurchaseVerification
	local OnBundlePurchaseRequest = p1.onBundlePurchaseRequest
	local OnPremiumPurchaseRequest = p1.onPremiumPurchaseRequest
	local OnRobloxPurchaseRequest = p1.onRobloxPurchaseRequest
	local OnPromptCollectiblesPurchaseRequest = p1.onPromptCollectiblesPurchaseRequest
	local OnSubscriptionPurchaseRequest = p1.onSubscriptionPurchaseRequest
	local OnCollectibleBundlePurchaseRequest = p1.onCollectibleBundlePurchaseRequest
	local OnRobloxSubscriptionPurchaseRequest = p1.onRobloxSubscriptionPurchaseRequest
	local OnVIPServerPurchaseRequest = p1.onVIPServerPurchaseRequest
	
	local function checkNewEventExists()
		-- upvalues: MarketplaceService (upval)
		return MarketplaceService.PromptPurchaseRequestedV2
	end
	
	local Element = if GetFFlagEnablePromptPurchaseRequestedV2Module() or GetFFlagEnablePromptPurchaseRequestedV2Take2Module() and pcall(checkNewEventExists) then Roact.createElement(ExternalEventConnectionModule, {
		event = MarketplaceService.PromptPurchaseRequestedV2,
		callback = OnPurchaseRequestV2
	}) else Roact.createElement(ExternalEventConnectionModule, {
		event = MarketplaceService.PromptPurchaseRequested,
		callback = OnPurchaseRequest
	})
	local Element1 = if pcall(function()
		-- upvalues: MarketplaceService (upval)
		return MarketplaceService.PromptCollectiblesPurchaseRequested
	end) then Roact.createElement(ExternalEventConnectionModule, {
		event = MarketplaceService.PromptCollectiblesPurchaseRequested,
		callback = OnPromptCollectiblesPurchaseRequest
	}) else nil
	local Element2 = if pcall(function()
		-- upvalues: MarketplaceService (upval)
		return MarketplaceService.PromptCollectibleBundlePurchaseRequested
	end) then Roact.createElement(ExternalEventConnectionModule, {
		event = MarketplaceService.PromptCollectibleBundlePurchaseRequested,
		callback = OnCollectibleBundlePurchaseRequest
	}) else nil
	local Element3 = if FFlagLuaAppsEnablePromptVIPServerPurchase then Roact.createElement(ExternalEventConnectionModule, {
		event = MarketplaceService.PromptVIPServerPurchaseRequested,
		callback = OnVIPServerPurchaseRequest
	}) else nil
	
	return Roact.createFragment({
		Element,
		Element1,
		Element2,
		Element3,
		RobloxPurchase = Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptRobloxPurchaseRequested,
			callback = OnRobloxPurchaseRequest
		}),
		Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptProductPurchaseRequested,
			callback = OnProductPurchaseRequest
		}),
		Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptGamePassPurchaseRequested,
			callback = OnPurchaseGamePassRequest
		}),
		Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.ServerPurchaseVerification,
			callback = OnServerPurchaseVerification
		}),
		Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptBundlePurchaseRequested,
			callback = OnBundlePurchaseRequest
		}),
		Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptPremiumPurchaseRequested,
			callback = OnPremiumPurchaseRequest
		}),
		Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptSubscriptionPurchaseRequested,
			callback = OnSubscriptionPurchaseRequest
		}),
		if FFlagEnablePromptRobloxSubscriptionPurchaseBindingModule then Roact.createElement(ExternalEventConnectionModule, {
			event = MarketplaceService.PromptRobloxSubscriptionPurchaseRequested,
			callback = OnRobloxSubscriptionPurchaseRequest
		}) else nil
	})
end))