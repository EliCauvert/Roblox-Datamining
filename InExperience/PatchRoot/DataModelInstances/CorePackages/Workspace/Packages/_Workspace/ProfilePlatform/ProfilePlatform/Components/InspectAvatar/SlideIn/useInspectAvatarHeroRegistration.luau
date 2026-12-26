-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.EditProfileBackground)
local GetInspectAvatarHeroStoreModule = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)

return function(Current)
	-- upvalues: ReactModule (copy), GetInspectAvatarHeroStoreModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(Current)
	UseRefResult1.current = Current
	local UseResult = ReactModule.useCallback(function(Scene)
		-- upvalues: UseRefResult1 (copy), Current (copy), UseRefResult (copy), GetInspectAvatarHeroStoreModule (upval)
		if UseRefResult1.current == Current then
			UseRefResult.current = { userId = Current, scene = Scene }
			GetInspectAvatarHeroStoreModule(false).setScene(Current, Scene)
		end
	end, { Current })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Current (copy), GetInspectAvatarHeroStoreModule (upval)
		return function()
			-- upvalues: UseRefResult (upval), Current (upval), GetInspectAvatarHeroStoreModule (upval)
			local Current1 = UseRefResult.current
			
			if Current1 and Current1.userId == Current then
				GetInspectAvatarHeroStoreModule(false).clearScene(Current, Current1.scene)
				UseRefResult.current = nil
			end
		end
	end, { Current })
	
	return UseResult
end