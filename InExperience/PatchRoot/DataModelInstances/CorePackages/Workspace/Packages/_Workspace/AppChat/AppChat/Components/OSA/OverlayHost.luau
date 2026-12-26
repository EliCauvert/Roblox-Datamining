-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local GroupOSADialogModule = require(AppChat.Components.OSA.GroupOSADialog)
local GetOverlayStoreModule = require(AppChat.Stores.GetOverlayStore)
local FFlagAppChatShowOSAOnPageEntry = require(Parent.SharedFlags).FFlagAppChatShowOSAOnPageEntry
local Data = { GroupOSADialog = GroupOSADialogModule }

return function(p1)
	-- upvalues: GetOverlayStoreModule (copy), SignalsReactModule (copy), ReactModule (copy), Data (copy), CryoModule (copy), FFlagAppChatShowOSAOnPageEntry (copy), ProviderContainer (copy)
	local OverlayStoreModule = GetOverlayStoreModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(OverlayStoreModule.getCurrentOverlay)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(OverlayStoreModule.getOverlayDefaultProps)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: OverlayStoreModule (copy)
		OverlayStoreModule.dismissOverlay()
	end, {})
	local OverlayType = UseSignalStateResult and UseSignalStateResult.overlayType
	local Entry = OverlayType and Data[OverlayType]
	
	if not Entry then
		return nil
	end
	local UnionResult = CryoModule.Dictionary.union(UseSignalStateResult1 or {}, UseSignalStateResult.overlayProps or {})
	
	if FFlagAppChatShowOSAOnPageEntry then
		local OnCloseFunction = UnionResult.onClose
		
		function UnionResult.onClose()
			-- upvalues: OnCloseFunction (copy), UseResult (copy)
			if OnCloseFunction then
				OnCloseFunction()
			end
			UseResult()
		end
	else
		UnionResult.onClose = UseResult
	end
	UnionResult.hasBackdrop = true
	UnionResult.disablePortal = false
	local Element = ReactModule.createElement(Entry, UnionResult)
	
	if p1.providers and #p1.providers > 0 then
		return ReactModule.createElement(ProviderContainer, { providers = p1.providers }, { Overlay = Element })
	else
		return Element
	end
end