-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local ReactModule = require(FriendsCalling.Parent.React)
local CallPipModule = require(FriendsCalling.Components.CallPip.CallPip)
local Host = {
	isInExperience = false,
	followsAppColorMode = true,
	displayOrder = require(FriendsCalling.CallPipDisplayOrder).InApp
}

return function()
	-- upvalues: ReactModule (copy), CallPipModule (copy), Host (copy)
	return ReactModule.createElement(CallPipModule, { host = Host })
end