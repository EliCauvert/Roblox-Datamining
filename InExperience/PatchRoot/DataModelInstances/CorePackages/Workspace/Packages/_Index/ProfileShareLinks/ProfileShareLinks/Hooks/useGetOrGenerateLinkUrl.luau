-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NetworkingModule = require(ProfileShareLinks.Networking.Networking)

return function()
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), NetworkingModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return (ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), NetworkingModule (upval)
		return UseDispatchResult(NetworkingModule.ShareLinksNetworking.GetOrGenerateLink.API({ linkType = "Profile" })):catch(function() end)
	end, { UseDispatchResult }))
end