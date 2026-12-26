-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local UnifiedPurchaseModalTypeEnum = require(Parent.IAPExperience).Enums.UnifiedPurchaseModalTypeEnum
local IsMultiItemPurchaseModule = require(PurchasePrompt.Utils.isMultiItemPurchase)
local RequestTypeModule = require(PurchasePrompt.Enums.RequestType)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagAXMISWithBlackbird = SharedFlagsModule.FFlagAXMISWithBlackbird
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlagsModule.FFlagLuaAppsEnablePromptVIPServerPurchase

return function(DeveloperSubscription)
	-- upvalues: RequestTypeModule (copy), UnifiedPurchaseModalTypeEnum (copy), FFlagAXMISWithBlackbird (copy), IsMultiItemPurchaseModule (copy), FFlagEnableUnifiedPurchaseFlowForDevSubs (copy), FFlagLuaAppsEnablePromptVIPServerPurchase (copy)
	return if DeveloperSubscription == RequestTypeModule.Experience then UnifiedPurchaseModalTypeEnum.Experience elseif FFlagAXMISWithBlackbird and DeveloperSubscription == RequestTypeModule.RobuxUpsell then UnifiedPurchaseModalTypeEnum.MultiItem elseif IsMultiItemPurchaseModule(DeveloperSubscription) then UnifiedPurchaseModalTypeEnum.MultiItem elseif FFlagEnableUnifiedPurchaseFlowForDevSubs and DeveloperSubscription == RequestTypeModule.DeveloperSubscription then UnifiedPurchaseModalTypeEnum.DeveloperSubscription elseif FFlagLuaAppsEnablePromptVIPServerPurchase and DeveloperSubscription == RequestTypeModule.VIPServer then UnifiedPurchaseModalTypeEnum.VIPServer else UnifiedPurchaseModalTypeEnum.SingleItem
end