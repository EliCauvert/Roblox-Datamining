-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCreation").Parent.React)
local UserInputService = game:GetService("UserInputService")

local function readKeyboardTop() --[[ Line: 20 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return if UserInputService.OnScreenKeyboardVisible then UserInputService.OnScreenKeyboardPosition.Y else nil
end

return function()
	-- upvalues: ReactModule (copy), readKeyboardTop (copy), UserInputService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(readKeyboardTop)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UserInputService (upval), readKeyboardTop (upval)
		local function update() --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseStateResult2 (upval), UserInputService (upval), readKeyboardTop (upval)
			UseStateResult2(readKeyboardTop())
		end
		
		local Connections = {
			UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(update),
			UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(update),
			UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(update)
		}
		update()
		
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, {})
	
	return UseStateResult
end