-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ConversationOverlay = require(Parent.AppChatNetworking).Constants.ConversationOverlay
local LoggerModule = require(AppChat.Logger)
local GetDeepValue2Module = require(AppChat.Utils.getDeepValue2)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStoreModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Stores.GetModalsStore) else nil
local UseConversationModalModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Hooks.useConversationModal) else nil
local Set = {
	[ConversationOverlay.TrustedConnectionCreated] = true,
	[ConversationOverlay.AddTrustedConnectionU18] = true,
	[ConversationOverlay.TrustedConnectionRequestU18] = true
}

return function(p1): boolean
	-- upvalues: FFlagAppChatUseSignalsForModalsModule (copy), UseConversationModalModule (copy), GetModalsStoreModule (copy), ConversationOverlay (copy), UseSelectorFunction (copy), GetDeepValue2Module (copy), Set (copy), LoggerModule (copy)
	local ModalVariant = nil
	if FFlagAppChatUseSignalsForModalsModule then
		local UseConversationModalModuleResult = UseConversationModalModule(GetModalsStoreModule(false).getConversationOverlays, p1)
		ModalVariant = UseConversationModalModuleResult and UseConversationModalModuleResult.modal_variant or ConversationOverlay.None
	else
		ModalVariant = UseSelectorFunction(function(p2)
			-- upvalues: GetDeepValue2Module (upval), p1 (copy)
			return GetDeepValue2Module(p2, `ChatAppReducer.Modals.conversationOverlays.{p1}.modal_variant`) or ""
		end)
	end
	local Entry = ModalVariant ~= "" and Set[ModalVariant]
	
	if not Entry and ModalVariant ~= ConversationOverlay.None and ModalVariant ~= "" then
		LoggerModule:warning(`Unsupported ConversationOverlay modal variant: {ModalVariant} for conversationId: {p1}`)
	end
	return not not Entry
end