-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Roact = require(FriendsLanding.dependencies).Roact
local FriendsLandingContextModule = require(FriendsLanding.FriendsLandingContext)
local FriendsLandingContainerModule = require(FriendsLanding.Components.FriendsLandingContainer)
local FriendsLandingScreen = Roact.PureComponent:extend("FriendsLandingScreen")
FriendsLandingScreen.defaultProps = { friends = {} }

function FriendsLandingScreen:render()
	-- upvalues: FriendsLandingContextModule (copy), Roact (copy), FriendsLandingContainerModule (copy)
	return FriendsLandingContextModule.with(function(_)
		-- upvalues: Roact (upval), FriendsLandingContainerModule (upval)
		return Roact.createElement(FriendsLandingContainerModule, {})
	end)
end

return FriendsLandingScreen