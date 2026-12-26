-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptLiteModule = require(Parent.PurchasePromptLite)
local Enums = require(Parent.PurchasePromptLite).Enums
local _ = require(PurchasePrompt.types)
local GetTTIEventNameFunction = PurchasePromptLiteModule.getTTIEventName
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local ConstantsModule = require(PurchasePrompt.Misc.Constants)
local ProductPurchaseContainerFPSDuration = game:DefineFastInt("ProductPurchaseContainerFPSDuration", 2)
local SharedFlagsModule = require(Parent.SharedFlags)
local FIntTTIUnifiedPurchaseSamplingRate = SharedFlagsModule.FIntTTIUnifiedPurchaseSamplingRate
local FFlagEnableEdpPreviewPurchaseSurface = SharedFlagsModule.FFlagEnableEdpPreviewPurchaseSurface
local FFlagEnableExperienceStorePurchaseSurface = SharedFlagsModule.FFlagEnableExperienceStorePurchaseSurface
local FFlagEnableInExperiencePurchaseModalMetricsModule = require(PurchasePrompt.Flags.FFlagEnableInExperiencePurchaseModalMetrics)
local Set = {
	[Enums.ProductPurchaseSurface.Catalog] = true,
	[Enums.ProductPurchaseSurface.EDP] = true
}

if FFlagEnableInExperiencePurchaseModalMetricsModule then
	Set[Enums.ProductPurchaseSurface.InExperience] = true
end
if FFlagEnableEdpPreviewPurchaseSurface then
	Set[Enums.ProductPurchaseSurface.EDPPreview] = true
end
if FFlagEnableExperienceStorePurchaseSurface then
	Set[Enums.ProductPurchaseSurface.ExperienceStore] = true
end
function emitPerformanceMetrics(p1, p2)
	-- upvalues: Set (copy)
	if p2 ~= nil and Set[p2] then
		emitFPSMetrics(p1, p2)
		emitTTIMetrics(p2)
	end
end

function emitFPSMetrics(Text, Text1)
	-- upvalues: IntervalPerformanceTracker (copy), ConstantsModule (copy), ProductPurchaseContainerFPSDuration (copy)
	IntervalPerformanceTracker:startTracking(ConstantsModule.PerformanceMetrics.Prefix.UnifiedPurchaseModal .. "_" .. Text .. "_" .. Text1, ProductPurchaseContainerFPSDuration, nil, true, true)
	IntervalPerformanceTracker:startTracking(ConstantsModule.PerformanceMetrics.Prefix.PurchaseModal .. "_" .. Text .. "_" .. Text1, ProductPurchaseContainerFPSDuration, nil, true, true)
end

function emitTTIMetrics(p1)
	-- upvalues: GetTTIEventNameFunction (copy), TimeToInteractiveTracker (copy), FIntTTIUnifiedPurchaseSamplingRate (copy)
	TimeToInteractiveTracker.trackEnd(GetTTIEventNameFunction(p1), {
		samplingRateOverride = FIntTTIUnifiedPurchaseSamplingRate
	})
end

return emitPerformanceMetrics