-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Parent
local Parent1 = script:FindFirstAncestor("AppBlox").Parent
local ReactModule = require(Parent.React)
local FFlagAppBloxComposerLatestReturnHandler = require(Parent1.SharedFlags).FFlagAppBloxComposerLatestReturnHandler

local function isReturnKey(KeyCode): boolean --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.KeypadEnter
end

local Methods = { current = function() end }

return function(p1)
	-- upvalues: ReactModule (copy), Methods (copy), FFlagAppBloxComposerLatestReturnHandler (copy), UserInputService (copy), isReturnKey (copy)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = Methods
	
	if FFlagAppBloxComposerLatestReturnHandler then
		UseRefResult2 = ReactModule.useRef(p1.onReturnPressed)
		UseRefResult2.current = p1.onReturnPressed
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy)
		if UseRefResult1.current then
			UseRefResult1.current:Disconnect()
			UseRefResult1.current = nil
		end
		UseRefResult.current = false
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseRefResult (copy), UserInputService (upval), UseRefResult1 (copy), FFlagAppBloxComposerLatestReturnHandler (upval), UseRefResult2 (ref), isReturnKey (upval)
		if p1.enabled and not UseRefResult.current then
			UseRefResult1.current = (p1.inputBegan or UserInputService.InputBegan):Connect(function(Input, p2)
				-- upvalues: FFlagAppBloxComposerLatestReturnHandler (upval), UseRefResult2 (upval), p1 (upval), UserInputService (upval), isReturnKey (upval)
				local KeyCode = Input.KeyCode
				
				if isReturnKey(KeyCode) then
					(if FFlagAppBloxComposerLatestReturnHandler then UseRefResult2.current else p1.onReturnPressed)(p2, UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift))
				end
			end)
			UseRefResult.current = true
		end
	end, if FFlagAppBloxComposerLatestReturnHandler then { p1.enabled, p1.inputBegan } else { p1.enabled, p1.onReturnPressed })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return function()
			-- upvalues: UseResult (upval)
			UseResult()
		end
	end, { UseResult })
	
	return { connect = UseResult1, disconnect = UseResult }
end