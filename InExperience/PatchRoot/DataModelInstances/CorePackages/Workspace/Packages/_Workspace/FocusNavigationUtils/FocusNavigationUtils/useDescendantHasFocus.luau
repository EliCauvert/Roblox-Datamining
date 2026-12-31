local GuiService = game:GetService("GuiService")
local ReactModule = require(script:FindFirstAncestor("FocusNavigationUtils").Parent.React)
local IsFocusInContainerModule = require(script.Parent.isFocusInContainer)
local UseAnyDescendantHasFocusModule = require(script.Parent.useAnyDescendantHasFocus)
local FFlagFocusNavigationSharedDescendantTrackingModule = require(script.Parent.Flags.FFlagFocusNavigationSharedDescendantTracking)

return function(p1)
	-- upvalues: FFlagFocusNavigationSharedDescendantTrackingModule (copy), ReactModule (copy), UseAnyDescendantHasFocusModule (copy), IsFocusInContainerModule (copy), GuiService (copy)
	if FFlagFocusNavigationSharedDescendantTrackingModule then
		return UseAnyDescendantHasFocusModule((ReactModule.useMemo(function()
			-- upvalues: p1 (copy)
			return if p1 then { p1 } else nil
		end, { p1 })))
	else
		local UseStateResult, UseStateResult2 = ReactModule.useState((IsFocusInContainerModule(p1)))
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseStateResult2 (copy), IsFocusInContainerModule (upval), GuiService (upval)
			local Connection = nil
			local AncestryChangedConnection = nil
			
			if p1 then
				UseStateResult2(IsFocusInContainerModule(p1))
				Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
					-- upvalues: AncestryChangedConnection (ref), IsFocusInContainerModule (upval), p1 (upval), GuiService (upval), UseStateResult2 (upval)
					if AncestryChangedConnection then
						AncestryChangedConnection:Disconnect()
					end
					local IsFocusInContainerModule1 = IsFocusInContainerModule(p1)
					local SelectedCoreObject = GuiService.SelectedCoreObject
					
					if IsFocusInContainerModule1 and SelectedCoreObject then
						AncestryChangedConnection = SelectedCoreObject.AncestryChanged:Connect(function()
							-- upvalues: SelectedCoreObject (copy), AncestryChangedConnection (upval), UseStateResult2 (upval), IsFocusInContainerModule (upval), p1 (upval)
							if SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") == nil then
								AncestryChangedConnection:Disconnect()
								UseStateResult2(IsFocusInContainerModule(p1))
							end
						end)
					end
					UseStateResult2(IsFocusInContainerModule1)
				end)
			else
				UseStateResult2(false)
			end
			return function()
				-- upvalues: Connection (ref), AncestryChangedConnection (ref)
				if Connection then
					Connection:Disconnect()
				end
				if AncestryChangedConnection then
					AncestryChangedConnection:Disconnect()
				end
			end
		end, { p1 })
		
		return UseStateResult
	end
end