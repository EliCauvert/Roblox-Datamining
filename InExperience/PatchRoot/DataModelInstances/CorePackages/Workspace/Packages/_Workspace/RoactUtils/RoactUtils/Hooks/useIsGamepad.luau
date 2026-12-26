-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local UserInputService = game:GetService("UserInputService")
local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)
local UseExternalEventModule = require(script.Parent.useExternalEvent)
local IsGamepadInputModule = require(script.Parent.Parent.isGamepadInput)

return function(p1)
	-- upvalues: UserInputService (copy), IsGamepadInputModule (copy), ReactModule (copy), UseExternalEventModule (copy)
	local p2 = p1 or UserInputService
	
	local function wasLastInputGamepad()
		-- upvalues: p2 (copy), IsGamepadInputModule (upval)
		return IsGamepadInputModule((p2:GetLastInputType()))
	end
	
	local UseStateResult, UseStateResult2 = ReactModule.useState(wasLastInputGamepad)
	UseExternalEventModule(p2.LastInputTypeChanged, (ReactModule.useCallback(function(p3)
		-- upvalues: IsGamepadInputModule (upval), UseStateResult2 (copy)
		local IsGamepadInputModule1 = IsGamepadInputModule(p3)
		
		if IsGamepadInputModule1 ~= nil then
			UseStateResult2(IsGamepadInputModule1)
		end
	end)))
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), wasLastInputGamepad (copy)
		UseStateResult2(wasLastInputGamepad())
	end, {})
	
	return UseStateResult
end