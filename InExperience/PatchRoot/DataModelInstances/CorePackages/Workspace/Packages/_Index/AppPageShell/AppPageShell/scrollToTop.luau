-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ResponsiveModule = require(script:FindFirstAncestor("AppPageShell").Parent.Responsive)

return function(Target)
	-- upvalues: UserGameSettings (copy), ResponsiveModule (copy), TweenService (copy), GuiService (copy)
	if UserGameSettings.ReducedMotion then
		Target.CanvasPosition = Vector2.new(0, 0)
		
		return
	end
	if ResponsiveModule.GetInputModeStore(false).getLastInputType(false) == ResponsiveModule.Input.Directional then
		local Tween = TweenService:Create(Target, TweenInfo.new(0.3), { CanvasPosition = Vector2.new(0, 0) })
		Tween:Play()
		Tween.Completed:Connect(function()
			-- upvalues: GuiService (upval), Target (copy)
			GuiService:Select(Target)
			task.defer(function()
				-- upvalues: Target (upval), GuiService (upval)
				if Target.Parent ~= nil then
					GuiService:Select(Target)
				end
			end)
		end)
	else
		Target:ScrollToTop()
	end
end