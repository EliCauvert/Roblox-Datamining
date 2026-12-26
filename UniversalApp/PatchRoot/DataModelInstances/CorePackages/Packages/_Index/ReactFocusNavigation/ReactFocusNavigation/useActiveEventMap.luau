-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.FocusNavigation)
local FocusNavigationContextModule = require(script.Parent.FocusNavigationContext)

return function()
	-- upvalues: ReactModule (copy), FocusNavigationContextModule (copy)
	local UseContextResult = ReactModule.useContext(FocusNavigationContextModule)
	local Value = if UseContextResult then UseContextResult.activeEventMap:getValue() else {}
	local UseStateResult, UseStateResult2 = ReactModule.useState(Value)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), Value (copy), UseStateResult2 (copy), UseContextResult (copy)
		if UseStateResult ~= Value then
			UseStateResult2(Value)
		end
		if UseContextResult then
			local SubscribeResult = UseContextResult.activeEventMap:subscribe(UseStateResult2)
			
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