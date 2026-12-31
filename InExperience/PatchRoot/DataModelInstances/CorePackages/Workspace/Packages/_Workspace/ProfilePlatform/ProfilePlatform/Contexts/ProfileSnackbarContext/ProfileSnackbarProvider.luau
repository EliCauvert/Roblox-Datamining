local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ReactModule = require(ProfilePlatform.Parent.React)
local ProfileBottomSnackbarModule = require(ProfilePlatform.Components.ProfileBottomSnackbar.ProfileBottomSnackbar)
local ProfileSnackbarContextModule = require(script.Parent.ProfileSnackbarContext)

return function(p1)
	-- upvalues: ReactModule (copy), ProfileSnackbarContextModule (copy), ProfileBottomSnackbarModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(0)
	local UseResult = ReactModule.useCallback(function(Text)
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		UseRefResult.current += 1
		UseStateResult2({ text = Text, shownAt = UseRefResult.current })
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	
	return ReactModule.createElement(ProfileSnackbarContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: UseResult (copy)
			return { showSnackbar = UseResult }
		end, { UseResult })
	}, {
		Children = ReactModule.createElement(ReactModule.Fragment, nil, p1.children),
		Snackbar = if UseStateResult then ReactModule.createElement(ProfileBottomSnackbarModule, {
			titleText = UseStateResult.text,
			shownAt = UseStateResult.shownAt,
			onClose = UseResult1
		}) else nil
	})
end