local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local AvatarPreviewUtilsModule = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewUtils)

return function(p1)
	-- upvalues: ReactModule (copy), AvatarPreviewUtilsModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), AvatarPreviewUtilsModule (upval)
		local Current = p1.current
		
		if Current == nil then
			return nil
		else
			local DisableChromeWindowDragResult = nil
			local MouseEnterConnection = Current.MouseEnter:Connect(function()
				-- upvalues: DisableChromeWindowDragResult (ref), AvatarPreviewUtilsModule (upval), Current (copy)
				if DisableChromeWindowDragResult then
					DisableChromeWindowDragResult.Interactable = true
					DisableChromeWindowDragResult = nil
				end
				DisableChromeWindowDragResult = AvatarPreviewUtilsModule.disableChromeWindowDrag(Current)
			end)
			local MouseLeaveConnection = Current.MouseLeave:Connect(function()
				-- upvalues: DisableChromeWindowDragResult (ref)
				if DisableChromeWindowDragResult then
					DisableChromeWindowDragResult.Interactable = true
					DisableChromeWindowDragResult = nil
				end
			end)
			
			return function()
				-- upvalues: MouseEnterConnection (copy), MouseLeaveConnection (copy), DisableChromeWindowDragResult (ref)
				MouseEnterConnection:Disconnect()
				MouseLeaveConnection:Disconnect()
				
				if DisableChromeWindowDragResult then
					DisableChromeWindowDragResult.Interactable = true
					DisableChromeWindowDragResult = nil
				end
			end
		end
	end, { p1 })
end