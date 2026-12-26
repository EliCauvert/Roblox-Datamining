-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local GuiService = game:GetService("GuiService")
local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.React)

local function getSelectionIsOutsideGuiObject(Current): boolean --[[ Line: 7 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	return GuiService.SelectedCoreObject and (not GuiService.SelectedCoreObject:IsDescendantOf(Current) and not (GuiService.SelectedCoreObject == Current))
end

return function(p1)
	-- upvalues: ReactModule (copy), GuiService (copy), getSelectionIsOutsideGuiObject (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), GuiService (upval), getSelectionIsOutsideGuiObject (upval)
		local Current = p1.current
		
		if Current then
			if getSelectionIsOutsideGuiObject(Current) then
				Current.Selectable = true
			else
				Current.Selectable = false
			end
		end
		local ChangedConnection = GuiService.Changed:Connect(function(p2)
			-- upvalues: p1 (upval), GuiService (upval), getSelectionIsOutsideGuiObject (upval)
			if p2 == "SelectedCoreObject" then
				local Current = p1.current
				
				if Current then
					if getSelectionIsOutsideGuiObject(Current) then
						Current.Selectable = true
						
						return
					end
					if GuiService.SelectedCoreObject == Current then
						Current.Selectable = false
						GuiService:Select(Current)
						
						return
					end
					if GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(Current) then
						Current.Selectable = false
					end
				end
			end
		end)
		
		return function()
			-- upvalues: ChangedConnection (copy)
			return ChangedConnection:Disconnect()
		end
	end, {})
end