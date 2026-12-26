-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GamepadService = game:GetService("GamepadService")
local FocusOffChromeSignalModule = require(script.Parent.Parent.FocusUtils.FocusOffChromeSignal)

return function(Callback: () -> ())
	-- upvalues: GamepadService (copy), FocusOffChromeSignalModule (copy)
	if GamepadService.GamepadCursorEnabled then return end
	FocusOffChromeSignalModule:fire()
	
	if Callback then
		Callback()
	end
end