local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local WorkshopWindowContextModule = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local RespawnDialogModule = require(script.Parent.RespawnDialog)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local SendCounterModule = if FFlagAvatarWorkshopTelemetryModule then require(AvatarWorkshop.Telemetry.sendCounter) else nil
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local SendUnifiedEventModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.sendUnifiedEvent) else nil
local UnifiedEventElementsModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.UnifiedEventElements) else nil

return function()
	-- upvalues: ReactModule (copy), WorkshopWindowContextModule (copy), UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), GetUiStateStoreModule (copy), FFlagAvatarWorkshopTelemetryModule (copy), FFlagAvatarWorkshopUnifiedEventsModule (copy), SendUnifiedEventModule (copy), UnifiedEventElementsModule (copy), SendCounterModule (copy), TelemetryModule (copy), RespawnDialogModule (copy)
	local UseContextResult = ReactModule.useContext(WorkshopWindowContextModule)
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(GetUiStateStoreModule)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		UseRefResult.current = true
		
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = false
		end
	end, {})
	local OnCloseFunction = UseContextResult.onClose
	local RespawnFunction = UseContextResult.respawn
	local RespawnEnabled = if FFlagAvatarWorkshopTelemetryModule or FFlagAvatarWorkshopUnifiedEventsModule then UseContextResult.respawnEnabled else nil
	local SetIsRespawnDialogOpenFunction = UseSignalStateResult1.setIsRespawnDialogOpen
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: SetIsRespawnDialogOpenFunction (copy)
		SetIsRespawnDialogOpenFunction(false)
	end, { SetIsRespawnDialogOpenFunction })
	local UseRefResult1 = ReactModule.useRef(false)
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult1 (copy), FFlagAvatarWorkshopUnifiedEventsModule (upval), SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), RespawnEnabled (copy), FFlagAvatarWorkshopTelemetryModule (upval), SendCounterModule (upval), TelemetryModule (upval), UseStateResult2 (copy), UseSignalStateResult (copy), UseRefResult (copy), UseResult (copy), OnCloseFunction (copy), RespawnFunction (copy)
		if UseRefResult1.current then return end
		UseRefResult1.current = true
		
		if FFlagAvatarWorkshopUnifiedEventsModule then
			SendUnifiedEventModule(if p1 == "Respawn" then UnifiedEventElementsModule.CONFIRM_SWITCH_AVATAR_BUTTON elseif RespawnEnabled then UnifiedEventElementsModule.DEFER_SWITCH_AVATAR_BUTTON else UnifiedEventElementsModule.DEFER_SWITCH_AVATAR_RESPAWN_DISABLED_BUTTON)
		end
		if FFlagAvatarWorkshopTelemetryModule then
			SendCounterModule(TelemetryModule.Counters.RespawnChoice, {
				choice = if p1 == "Respawn" then TelemetryModule.RespawnChoices.Respawn else TelemetryModule.RespawnChoices.Later,
				respawnEnabled = tostring(RespawnEnabled)
			})
		end
		UseStateResult2(p1)
		task.spawn(function()
			-- upvalues: UseSignalStateResult (upval), UseRefResult1 (upval), UseRefResult (upval), UseStateResult2 (upval), UseResult (upval), OnCloseFunction (upval), p1 (copy), RespawnFunction (upval)
			local SaveResult = UseSignalStateResult.save()
			UseRefResult1.current = false
			
			if UseRefResult.current then
				UseStateResult2(nil)
				
				if SaveResult then
					UseResult()
					OnCloseFunction()
				end
			end
			if SaveResult and p1 == "Respawn" then
				RespawnFunction()
			end
		end)
	end, {
		UseSignalStateResult,
		UseResult,
		OnCloseFunction,
		RespawnFunction,
		RespawnEnabled
	})
	
	return ReactModule.createElement(RespawnDialogModule, {
		respawnEnabled = UseContextResult.respawnEnabled,
		savingChoice = UseStateResult,
		onRespawn = ReactModule.useCallback(function()
			-- upvalues: UseResult1 (copy)
			UseResult1("Respawn")
		end, { UseResult1 }),
		onDefer = ReactModule.useCallback(function()
			-- upvalues: UseResult1 (copy)
			UseResult1("Defer")
		end, { UseResult1 }),
		onClose = ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy), FFlagAvatarWorkshopTelemetryModule (upval), SendCounterModule (upval), TelemetryModule (upval), RespawnEnabled (copy), UseResult (copy)
			if not UseRefResult1.current then
				if FFlagAvatarWorkshopTelemetryModule then
					SendCounterModule(TelemetryModule.Counters.RespawnChoice, {
						choice = TelemetryModule.RespawnChoices.Dismissed,
						respawnEnabled = tostring(RespawnEnabled)
					})
				end
				UseResult()
			end
		end, { UseResult, RespawnEnabled })
	})
end