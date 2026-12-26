-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local ReactModule = require(MomentsCreation.Parent.React)
local UserInputService = game:GetService("UserInputService")
local ComputeKeyboardInsetModule = require(MomentsCreation.Utils.computeKeyboardInset)

return function(p1)
	-- upvalues: ReactModule (copy), ComputeKeyboardInsetModule (copy), UserInputService (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), ComputeKeyboardInsetModule (upval), p1 (copy), UserInputService (upval), UseBindingResult2 (copy)
		local Current = UseRefResult.current
		UseBindingResult2((ComputeKeyboardInsetModule(p1, UserInputService.OnScreenKeyboardVisible, UserInputService.OnScreenKeyboardPosition.Y, if Current == nil then 0 else Current.AbsolutePosition.Y + Current.AbsoluteSize.Y, UserInputService.OnScreenKeyboardSize.Y)))
	end, { p1 })
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), UseResult (copy)
		UseRefResult.current = Current
		UseResult()
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy), p1 (copy), UserInputService (upval)
		UseResult()
		
		if not p1 then return end
		local Connections = {
			UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(UseResult),
			UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(UseResult),
			UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(UseResult)
		}
		
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, { p1, UseResult })
	
	return UseBindingResult, UseResult1
end