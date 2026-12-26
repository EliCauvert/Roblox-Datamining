-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent.React)
local Context = ReactModule.createContext(nil)

return {
	Context = Context,
	Provider = Context.Provider,
	useEditProfileImageActions = function()
		-- upvalues: ReactModule (copy), Context (copy)
		local UseContextResult = ReactModule.useContext(Context)
		
		if UseContextResult == nil then
			error("useEditProfileImageActions must be used within an EditProfileImageActions Provider")
		end
		return UseContextResult
	end
}