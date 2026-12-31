local GuiServiceModule = require(script.Parent.Parent.Services.GuiService)
local _ = require(script.Parent.Types)

return function(_)
	-- upvalues: GuiServiceModule (copy)
	if GuiServiceModule:GetGuiIsVisible(Enum.GuiType.Custom) then
		GuiServiceModule:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
		
		return function()
			-- upvalues: GuiServiceModule (upval)
			if not GuiServiceModule:GetGuiIsVisible(Enum.GuiType.Custom) then
				GuiServiceModule:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
			end
		end
	else
		return nil
	end
end