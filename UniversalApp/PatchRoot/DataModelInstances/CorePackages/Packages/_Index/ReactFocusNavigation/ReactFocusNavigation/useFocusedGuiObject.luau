-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script.Parent.Parent.React)
local FocusNavigationContextModule = require(script.Parent.FocusNavigationContext)

return function()
	-- upvalues: ReactModule (copy), FocusNavigationContextModule (copy)
	local UseContextResult = ReactModule.useContext(FocusNavigationContextModule)
	local Value = if UseContextResult then UseContextResult.focusedGuiObject:getValue() else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(Value)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), Value (copy), UseStateResult2 (copy), UseContextResult (copy)
		if UseStateResult ~= Value then
			UseStateResult2(Value)
		end
		if UseContextResult then
			local SubscribeResult = UseContextResult.focusedGuiObject:subscribe(UseStateResult2)
			
			return function()
				-- upvalues: SubscribeResult (copy)
				SubscribeResult:unsubscribe()
			end
		else
			return nil
		end
	end, { UseContextResult })
	
	return UseStateResult
end