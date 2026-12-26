-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

return function()
	-- upvalues: UserInputService (copy), GuiService (copy)
	local FocusedTextBox = UserInputService:GetFocusedTextBox()
	
	if FocusedTextBox then
		FocusedTextBox:ReleaseFocus()
	end
	if GuiService.SelectedObject ~= nil then
		GuiService.SelectedObject = nil
	end
end