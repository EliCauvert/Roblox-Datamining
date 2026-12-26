-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local ReactModule = require(CurrencyTransfers.Parent.React)
local TransferFAEBlockSheetModule = require(CurrencyTransfers.Components.Generic.TransferFAEBlockSheet)
local SubscriptionUpsellContainerModule = require(CurrencyTransfers.Components.Generic.SubscriptionUpsellContainer)
local VPCBlockContainerModule = require(CurrencyTransfers.Components.Generic.VPCBlockContainer)
local UseTransferStoreModule = require(CurrencyTransfers.Hooks.useTransferStore)
local _ = require(CurrencyTransfers.Enums.TransferDirection)
local AmpWizardTransferConstantsModule = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)

return function(_)
	-- upvalues: UseTransferStoreModule (copy), AmpWizardTransferConstantsModule (copy), ReactModule (copy), SubscriptionUpsellContainerModule (copy), TransferFAEBlockSheetModule (copy), VPCBlockContainerModule (copy)
	local UseTransferStoreModuleResult = UseTransferStoreModule()
	local Direction = UseTransferStoreModuleResult.getDirection(false)
	local AmpRecourseActions = UseTransferStoreModuleResult.getAmpRecourseActions(false)
	local AmpFeatureCheck = UseTransferStoreModuleResult.getAmpFeatureCheck(false)
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	
	if AmpRecourseActions then
		for _, AmpRecourseAction in ipairs(AmpRecourseActions) do
			if AmpRecourseAction == AmpWizardTransferConstantsModule.RECOURSE_PLUS_SUBSCRIPTION then
				Flag = true
			elseif AmpRecourseAction == AmpWizardTransferConstantsModule.RECOURSE_ID_VERIFICATION or AmpRecourseAction == AmpWizardTransferConstantsModule.RECOURSE_AGE_ESTIMATION then
				Flag1 = true
			elseif AmpRecourseAction == AmpWizardTransferConstantsModule.RECOURSE_PARENT_LINK or AmpRecourseAction == AmpWizardTransferConstantsModule.RECOURSE_PARENT_CONSENT then
				Flag2 = true
			end
		end
	end
	local Data = {
		direction = Direction,
		ampRecourseActions = AmpRecourseActions,
		ampFeatureCheck = AmpFeatureCheck
	}
	
	if Flag and Direction then
		return ReactModule.createElement(SubscriptionUpsellContainerModule, {
			direction = Data.direction,
			ampRecourseActions = Data.ampRecourseActions,
			ampFeatureCheck = Data.ampFeatureCheck
		})
	elseif Flag1 and Direction then
		return ReactModule.createElement(TransferFAEBlockSheetModule, {
			direction = Data.direction,
			ampRecourseActions = Data.ampRecourseActions,
			ampFeatureCheck = Data.ampFeatureCheck
		})
	elseif Flag2 and Direction then
		return ReactModule.createElement(VPCBlockContainerModule, {
			direction = Data.direction,
			ampRecourseActions = Data.ampRecourseActions,
			ampFeatureCheck = Data.ampFeatureCheck
		})
	else
		return ReactModule.createElement(ReactModule.Fragment)
	end
end