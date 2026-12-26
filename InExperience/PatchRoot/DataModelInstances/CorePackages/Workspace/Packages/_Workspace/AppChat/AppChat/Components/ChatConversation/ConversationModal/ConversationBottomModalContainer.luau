-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local _ = require(AppChat.types)
local ConversationBottomModal = require(Parent.AppChatNetworking).Constants.ConversationBottomModal
local ModalConfigurationModule = require(AppChat.Models.ModalConfiguration)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetDeepValue2Module = require(AppChat.Utils.getDeepValue2)
local SocialExperimentsModule = require(Parent.SocialExperiments)
local FFlagTestDeviceForFAEUpsell = SocialExperimentsModule.FFlagTestDeviceForFAEUpsell
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStoreModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Stores.GetModalsStore) else nil
local UseConversationModalModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Hooks.useConversationModal) else nil
local DeviceMeetsRequirementsForFAEFunction = SocialExperimentsModule.deviceMeetsRequirementsForFAE
local ConversationModalModule = require(script.Parent.ConversationModal)
local AppChatFAEBannerModule = require(AppChat.Components.FaeBanner.AppChatFAEBanner)
local Data = {
	shouldShowLegacyBottomModal = false,
	onHeightChanged = function(_) end
}

return ReactModule.memo(function(p1)
	-- upvalues: CryoModule (copy), Data (copy), FFlagAppChatUseSignalsForModalsModule (copy), UseConversationModalModule (copy), GetModalsStoreModule (copy), ModalConfigurationModule (copy), UseSelectorFunction (copy), GetDeepValue2Module (copy), ReactModule (copy), ConversationBottomModal (copy), AppChatFAEBannerModule (copy), FFlagTestDeviceForFAEUpsell (copy), DeviceMeetsRequirementsForFAEFunction (copy), ConversationModalModule (copy), FoundationModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local UseConversationModalModuleResult = if FFlagAppChatUseSignalsForModalsModule then UseConversationModalModule(GetModalsStoreModule(false).getConversationBottomModals, UnionResult.conversationId) or ModalConfigurationModule.defaultConversationBottomModal else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValue2Module (upval), UnionResult (copy), ModalConfigurationModule (upval)
		return GetDeepValue2Module(p2, `ChatAppReducer.Modals.conversationBottomModals.{UnionResult.conversationId}`) or ModalConfigurationModule.default
	end)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UnionResult (copy)
		UnionResult.onHeightChanged(Frame.AbsoluteSize.Y)
	end, { UnionResult.onHeightChanged })
	local Element = if not UnionResult.shouldShowChatInputBar and UseConversationModalModuleResult and UseConversationModalModuleResult.modal_variant ~= nil and UseConversationModalModuleResult.modal_variant ~= ConversationBottomModal.None then ReactModule.createElement(AppChatFAEBannerModule, {
		modalConfiguration = UseConversationModalModuleResult,
		conversationId = UnionResult.conversationId
	}) else nil
	
	if FFlagTestDeviceForFAEUpsell and not DeviceMeetsRequirementsForFAEFunction() then
		return nil
	end
	if not Element and UnionResult.shouldShowLegacyBottomModal then
		Element = ReactModule.createElement(ConversationModalModule, { bodyText = UnionResult.legacyBottomModalText })
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-y size-full-0",
		LayoutOrder = UnionResult.layoutOrder,
		onAbsoluteSizeChanged = UseResult
	}, { ConversationBottomModal = Element })
end)