-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfileModule = require(Parent.DataHydration.UserProfile)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: ReactModule (copy), UserProfileModule (copy), UseSignalStateFunction (copy)
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: UserProfileModule (upval), p1 (copy)
		return UserProfileModule.getAndFetchUserInfo(p1).info
	end, { p1 })))
	
	return UseSignalStateResult ~= nil and UseSignalStateResult.hasVerifiedBadge
end