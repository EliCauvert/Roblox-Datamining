-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

return function(Callback: () -> ())
	-- upvalues: GuiService (copy), RunService (copy)
	GuiService.SelectedCoreObject = nil
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	
	if Callback then
		Callback()
	end
	game:Shutdown()
end