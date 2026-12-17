local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local GuiService = game:GetService("GuiService")

return function(p1)
	-- upvalues: ReactModule (copy), GuiService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: GuiService (upval), p1 (copy), UseStateResult2 (copy)
		local function update()
			-- upvalues: GuiService (upval), p1 (upval), UseStateResult2 (upval)
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local Current = p1.current
			UseStateResult2(SelectedCoreObject ~= nil and (Current ~= nil and SelectedCoreObject:IsDescendantOf(Current)))
		end
		
		local SelectedCoreObject = GuiService.SelectedCoreObject
		local Current = p1.current
		UseStateResult2(SelectedCoreObject ~= nil and (Current ~= nil and SelectedCoreObject:IsDescendantOf(Current)))
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(update)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, { p1 })
	
	return UseStateResult
end