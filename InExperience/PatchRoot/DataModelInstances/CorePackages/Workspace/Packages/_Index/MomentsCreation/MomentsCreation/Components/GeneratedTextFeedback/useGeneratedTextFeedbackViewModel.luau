-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalization = LocalizationModule.Hooks.useLocalization
local UseStateFunction = ReactModule.useState
local UseSignalStateFunction = SignalsReactModule.useSignalState
local GetCreationFlowStoreModule = require(MomentsCreation.Stores.GetCreationFlowStore)
local UseCreationControllerModule = require(MomentsCreation.CreationController.useCreationController)
local FireAnalyticsEventModule = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local MakeCreationEventFieldsModule = require(MomentsCreation.Analytics.makeCreationEventFields)
local _ = require(script.Parent.GeneratedTextFeedbackView)
local EventNames = MomentsCommonModule.Analytics.EventNames
local SessionManager = MomentsCommonModule.Analytics.SessionManager
local FunnelEventNames = MomentsCommonModule.Analytics.FunnelEventNames
local Config = {
	disclosure = "Feature.Moments.Description.GenerateTextFeedbackDisclosure"
}

local function fireFeedbackEvent(EditingFlowGenerateTextFeedbackThumbsDownNotHelpful) --[[ Line: 36 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SessionManager (copy), FunnelEventNames (copy), FireAnalyticsEventModule (copy), MakeCreationEventFieldsModule (copy)
	FireAnalyticsEventModule(EditingFlowGenerateTextFeedbackThumbsDownNotHelpful, MakeCreationEventFieldsModule.makeCreationBaseFields((SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow))))
end

return function(p1)
	-- upvalues: GetCreationFlowStoreModule (copy), UseCreationControllerModule (copy), UseLocalization (copy), Config (copy), UseSignalStateFunction (copy), UseStateFunction (copy), EventNames (copy), SessionManager (copy), FunnelEventNames (copy), FireAnalyticsEventModule (copy), MakeCreationEventFieldsModule (copy), fireFeedbackEvent (copy)
	local CreationFlowStoreModule = GetCreationFlowStoreModule(false)
	local UseCreationControllerModuleResult = UseCreationControllerModule()
	local Success, Result = pcall(UseLocalization, Config)
	local Result1 = if Success then Result else {}
	local UseSignalStateResult = UseSignalStateFunction(CreationFlowStoreModule.getGeneratedDescription)
	local UseStateResult, UseStateResult2 = UseStateFunction(nil)
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	
	return {
		visible = UseSignalStateResult ~= nil,
		layoutOrder = p1.layoutOrder,
		disclosureText = Result1.disclosure or "",
		selectedAction = UseStateResult,
		showReasonDialog = UseStateResult1,
		onThumbsUp = function()
			-- upvalues: UseStateResult (copy), UseStateResult2 (copy), EventNames (upval), SessionManager (upval), FunnelEventNames (upval), FireAnalyticsEventModule (upval), MakeCreationEventFieldsModule (upval), UseCreationControllerModuleResult (copy), fireFeedbackEvent (upval)
			if UseStateResult ~= "thumbs_up" then
				UseStateResult2("thumbs_up")
				fireFeedbackEvent(EventNames.EditingFlowGenerateTextFeedbackThumbsUp)
				UseCreationControllerModuleResult.submitGeneratedTextFeedback("thumbs_up")
			end
		end,
		onThumbsDown = function()
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(true)
		end,
		onNotHelpful = function()
			-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), EventNames (upval), SessionManager (upval), FunnelEventNames (upval), FireAnalyticsEventModule (upval), MakeCreationEventFieldsModule (upval), UseCreationControllerModuleResult (copy), fireFeedbackEvent (upval)
			UseStateResult2("thumbs_down")
			UseStateResult2_1(false)
			fireFeedbackEvent(EventNames.EditingFlowGenerateTextFeedbackThumbsDownNotHelpful)
			UseCreationControllerModuleResult.submitGeneratedTextFeedback("not_helpful")
		end,
		onPolicyViolation = function()
			-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), EventNames (upval), SessionManager (upval), FunnelEventNames (upval), FireAnalyticsEventModule (upval), MakeCreationEventFieldsModule (upval), UseCreationControllerModuleResult (copy), fireFeedbackEvent (upval)
			UseStateResult2("thumbs_down")
			UseStateResult2_1(false)
			fireFeedbackEvent(EventNames.EditingFlowGenerateTextFeedbackThumbsDownPolicy)
			UseCreationControllerModuleResult.submitGeneratedTextFeedback("policy_violation")
		end,
		onDismissDialog = function()
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(false)
		end
	}
end