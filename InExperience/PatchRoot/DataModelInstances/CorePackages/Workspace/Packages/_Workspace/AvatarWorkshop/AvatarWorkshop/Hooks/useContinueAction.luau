local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local WorkshopWindowContextModule = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local SendUnifiedEventModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.sendUnifiedEvent) else nil
local UnifiedEventElementsModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.UnifiedEventElements) else nil

return function(p1)
	-- upvalues: ReactModule (copy), WorkshopWindowContextModule (copy), UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), GetUiStateStoreModule (copy), FFlagAvatarWorkshopUnifiedEventsModule (copy), SendUnifiedEventModule (copy), UnifiedEventElementsModule (copy)
	local OnCloseFunction = ReactModule.useContext(WorkshopWindowContextModule).onClose
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(GetUiStateStoreModule)
	
	return ReactModule.useCallback(function()
		-- upvalues: FFlagAvatarWorkshopUnifiedEventsModule (upval), SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), p1 (copy), UseSignalStateResult (copy), UseSignalStateResult1 (copy), OnCloseFunction (copy)
		if FFlagAvatarWorkshopUnifiedEventsModule then
			SendUnifiedEventModule(UnifiedEventElementsModule.SWITCH_AVATAR_BUTTON, {
				view = p1 or "",
				hasChanges = tostring(UseSignalStateResult.getHasChanges(false)),
				hasPendingAvatar = tostring(UseSignalStateResult.getHasPendingAvatar(false))
			})
		end
		if UseSignalStateResult.getHasChanges(false) or UseSignalStateResult.getHasPendingAvatar(false) then
			UseSignalStateResult1.setIsRespawnDialogOpen(true)
			
			return
		else
			OnCloseFunction()
		end
	end, {
		UseSignalStateResult,
		UseSignalStateResult1,
		OnCloseFunction,
		p1
	})
end