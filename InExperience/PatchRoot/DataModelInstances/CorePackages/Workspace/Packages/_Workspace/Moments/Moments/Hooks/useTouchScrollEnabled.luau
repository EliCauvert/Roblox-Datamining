-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)

return function()
	-- upvalues: ReactModule (copy), UserInputService (copy)
	local function isNonTouch(UserInputType): boolean --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
		return UserInputType == Enum.UserInputType.MouseWheel or (UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.MouseMovement or UserInputType == Enum.UserInputType.Keyboard))
	end
	
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: UserInputService (upval), isNonTouch (copy)
		local LastInputType = UserInputService:GetLastInputType()
		
		return not isNonTouch(LastInputType)
	end)
	ReactModule.useEffect(function()
		-- upvalues: UserInputService (upval), UseStateResult2 (copy), isNonTouch (copy)
		local LastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:Connect(function(UserInputType)
			-- upvalues: UseStateResult2 (upval), isNonTouch (upval)
			if UserInputType == Enum.UserInputType.Touch then
				UseStateResult2(true)
				
				return
			end
			if isNonTouch(UserInputType) then
				UseStateResult2(false)
			end
		end)
		
		return function()
			-- upvalues: LastInputTypeChangedConnection (copy)
			LastInputTypeChangedConnection:Disconnect()
		end
	end, {})
	
	return UseStateResult
end