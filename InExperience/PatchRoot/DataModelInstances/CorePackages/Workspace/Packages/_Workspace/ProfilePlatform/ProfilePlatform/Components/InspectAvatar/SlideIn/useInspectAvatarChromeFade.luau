-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local GetInspectAvatarHeroStoreModule = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), GetInspectAvatarHeroStoreModule (copy), UseSignalStateFunction (copy)
	return UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetInspectAvatarHeroStoreModule (upval), p1 (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: GetInspectAvatarHeroStoreModule (upval), p1 (upval)
			return GetInspectAvatarHeroStoreModule(p2).getChromeFades(p2)[p1]
		end)
	end, { p1 })))
end