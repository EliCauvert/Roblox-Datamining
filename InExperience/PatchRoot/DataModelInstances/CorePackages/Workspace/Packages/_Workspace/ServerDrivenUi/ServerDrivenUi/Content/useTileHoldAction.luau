-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.FocusNavigationUtils)

return function(p1, Callback, Callback1)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(false)
	local Enabled = p1 ~= nil
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: Callback (copy), Enabled (copy), UseStateResult2 (copy)
		if Callback then
			Callback(p2)
		end
		if Enabled then
			UseStateResult2(p2)
		end
	end, { Callback, Enabled })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), Callback1 (copy)
		if UseRefResult.current then return end
		if Callback1 then
			Callback1()
		end
	end, { Callback1 })
	local OnHoldCompleted = if p1 then p1.onHoldCompleted else nil
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: OnHoldCompleted (copy)
		if OnHoldCompleted then
			OnHoldCompleted(nil, p2)
		end
	end, { OnHoldCompleted })
	local UseResult3 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy)
		UseRefResult.current = Current
	end, {})
	
	return {
		tileRef = UseResult,
		onActivated = UseResult1,
		holdDetectorProps = if p1 and UseStateResult then {
			disableRegularActionOnHoldIntent = nil,
			guiObject = UseStateResult,
			onHoldDetected = UseResult2,
			setDisabledForHold = UseResult3,
			keyCode = p1.keyCode,
			focusNavigationEventName = p1.focusNavigationEventName
		} else nil
	}
end