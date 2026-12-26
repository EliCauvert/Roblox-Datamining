-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("UserSearch").Parent
local ReactModule = require(Parent.React)
local UserSearchBar = require(Parent.SocialCommon).Components.UserSearchBar.UserSearchBar

return function(p1)
	-- upvalues: ReactModule (copy), UserSearchBar (copy)
	local InitialInputText = p1.initialInputText
	local SearchPlaceholderText = p1.searchPlaceholderText
	local CancelText = p1.cancelText
	local OnCancel = p1.onCancel
	local OnSubmitFunction = p1.onSubmit
	local CaptureFocusOnMount = p1.captureFocusOnMount
	local UseRefResult = ReactModule.useRef("")
	local UseRefResult1 = ReactModule.useRef("")
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy)
		UseRefResult1.current = UseRefResult.current
		UseRefResult.current = Current
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), OnSubmitFunction (copy)
		if UseRefResult.current ~= UseRefResult1.current then
			UseRefResult1.current = UseRefResult.current
			OnSubmitFunction(UseRefResult.current)
		end
	end, { OnSubmitFunction })
	local UseResult2 = ReactModule.useCallback(function(Enabled, p2)
		-- upvalues: UseResult1 (copy)
		if Enabled == false and p2 then
			UseResult1()
		end
	end, { UseResult1 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseResult1 (copy)
		UseResult1()
	end, { UseResult1 })
	
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) }, {
		maxSize = ReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(400, math.huge) }),
		userSearchBar = ReactModule.createElement(UserSearchBar, {
			initialInputText = InitialInputText,
			cancelText = CancelText,
			searchPlaceholderText = SearchPlaceholderText,
			captureFocusOnMount = CaptureFocusOnMount,
			cancelCallback = OnCancel,
			textChangedCallback = UseResult,
			focusChangedCallback = UseResult2,
			returnPressedFromOnScreenKeyboardCallback = UseResult3
		})
	})
end