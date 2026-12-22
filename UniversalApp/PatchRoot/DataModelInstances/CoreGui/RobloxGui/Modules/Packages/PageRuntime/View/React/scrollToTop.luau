local GetFocusManagerFunction = require(script:FindFirstAncestor("PageRuntime").Parent.AppFocus.createFocusManager).getFocusManager
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

return function(Target, p1)
	-- upvalues: UserGameSettings (copy), TweenService (copy), GetFocusManagerFunction (copy)
	if UserGameSettings.ReducedMotion then
		Target.CanvasPosition = Vector2.new(0, 0)
		
		return
	end
	if p1.getLastInputMode(false) == "Focus" then
		local Tween = TweenService:Create(Target, TweenInfo.new(0.3), { CanvasPosition = Vector2.new(0, 0) })
		Tween:Play()
		Tween.Completed:Connect(function(PlaybackState)
			-- upvalues: GetFocusManagerFunction (upval), Target (copy)
			if PlaybackState == Enum.PlaybackState.Completed then
				local FocusManager = GetFocusManagerFunction()
				FocusManager.select(Target)
				task.defer(function()
					-- upvalues: Target (upval), FocusManager (copy)
					if Target.Parent ~= nil then
						FocusManager.select(Target)
					end
				end)
				
				return
			end
		end)
		
		return
	else
		Target:ScrollToTop()
	end
end