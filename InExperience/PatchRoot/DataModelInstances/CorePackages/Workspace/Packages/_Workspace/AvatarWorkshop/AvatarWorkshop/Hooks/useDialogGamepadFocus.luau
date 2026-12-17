local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local WorkshopDialogRegistryModule = require(AvatarWorkshop.Utils.workshopDialogRegistry)

return function(Current)
	-- upvalues: ReactModule (copy), WorkshopDialogRegistryModule (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef(nil)
	
	return (ReactModule.useCallback(function(Gui)
		-- upvalues: UseRefResult1 (copy), WorkshopDialogRegistryModule (upval), UseRefResult (copy)
		local CurrentFunction: () -> () = UseRefResult1.current
		
		if CurrentFunction then
			UseRefResult1.current = nil
			CurrentFunction()
		end
		if Gui then
			if Gui:IsA("GuiObject") then
				Gui.SelectionGroup = true
				Gui.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
				Gui.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
				Gui.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
				Gui.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
			end
			UseRefResult1.current = WorkshopDialogRegistryModule.register(Gui, function()
				-- upvalues: UseRefResult (upval)
				local CurrentFunction: () -> () = UseRefResult.current
				
				if CurrentFunction then
					CurrentFunction()
				end
			end)
		end
	end, {}))
end