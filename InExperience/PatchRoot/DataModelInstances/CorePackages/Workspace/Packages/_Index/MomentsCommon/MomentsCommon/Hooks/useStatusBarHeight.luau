-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local ReactModule = require(Parent.React)
local ShouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets

local function readStatusBarHeight() --[[ Line: 33 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ShouldUseDeviceSafeInsets (copy), UserInputService (copy)
	if ShouldUseDeviceSafeInsets then
		return 0
	else
		local StatusBarSize = UserInputService.StatusBarSize
		
		return if StatusBarSize then StatusBarSize.Y else 0
	end
end

return function()
	-- upvalues: ReactModule (copy), ShouldUseDeviceSafeInsets (copy), UserInputService (copy), readStatusBarHeight (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: ShouldUseDeviceSafeInsets (upval), UserInputService (upval)
		if ShouldUseDeviceSafeInsets then
			return 0
		else
			local StatusBarSize = UserInputService.StatusBarSize
			
			return if StatusBarSize then StatusBarSize.Y else 0
		end
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), ShouldUseDeviceSafeInsets (upval), UserInputService (upval), readStatusBarHeight (upval)
		local StatusBarHeight = readStatusBarHeight()
		UseStateResult2(StatusBarHeight)
		local Connection = UserInputService:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: UseStateResult2 (upval), ShouldUseDeviceSafeInsets (upval), UserInputService (upval), readStatusBarHeight (upval)
			local StatusBarHeight = readStatusBarHeight()
			UseStateResult2(StatusBarHeight)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	
	return UseStateResult
end