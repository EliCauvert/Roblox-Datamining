local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)
local ProfileSnackbarContextModule = require(script.Parent.ProfileSnackbarContext)

return function()
	-- upvalues: ReactModule (copy), ProfileSnackbarContextModule (copy)
	return ReactModule.useContext(ProfileSnackbarContextModule).showSnackbar
end