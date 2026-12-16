local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local UseChatIsVisibleModule = require(AppChat.Hooks.useChatIsVisible)

local function _(p1): boolean
	return p1 == nil or p1.isFocused() == true
end

return function()
	-- upvalues: UseChatIsVisibleModule (copy), ReactModule (copy), RoactNavigationModule (copy)
	local UseChatIsVisibleModuleResult = UseChatIsVisibleModule()
	local UseContextResult = ReactModule.useContext(RoactNavigationModule.Context)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: UseContextResult (copy)
		return UseContextResult == nil or UseContextResult.isFocused() == true
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseContextResult (copy), RoactNavigationModule (upval)
		UseStateResult2(UseContextResult == nil or UseContextResult.isFocused() == true)
		
		if UseContextResult == nil then
			return nil
		else
			local AddListenerResult = UseContextResult.addListener(RoactNavigationModule.Events.WillFocus, function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(true)
			end)
			local AddListenerResult1 = UseContextResult.addListener(RoactNavigationModule.Events.WillBlur, function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(false)
			end)
			
			return function()
				-- upvalues: AddListenerResult (copy), AddListenerResult1 (copy)
				AddListenerResult.remove()
				AddListenerResult1.remove()
			end
		end
	end, { UseContextResult })
	
	return UseStateResult and UseChatIsVisibleModuleResult
end