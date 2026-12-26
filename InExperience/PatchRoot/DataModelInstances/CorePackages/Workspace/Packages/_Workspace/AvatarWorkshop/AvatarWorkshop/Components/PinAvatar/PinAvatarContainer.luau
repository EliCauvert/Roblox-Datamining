-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local PinAvatarViewModule = require(script.Parent.PinAvatarView)
local UsePinAvatarViewModelModule = require(script.Parent.usePinAvatarViewModel)

return function()
	-- upvalues: UsePinAvatarViewModelModule (copy), ReactModule (copy), PinAvatarViewModule (copy)
	return ReactModule.createElement(PinAvatarViewModule, (UsePinAvatarViewModelModule()))
end