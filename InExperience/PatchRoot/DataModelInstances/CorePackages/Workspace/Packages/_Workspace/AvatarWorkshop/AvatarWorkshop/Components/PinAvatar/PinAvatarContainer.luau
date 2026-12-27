local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local PinAvatarViewModule = require(script.Parent.PinAvatarView)
local UsePinAvatarViewModelModule = require(script.Parent.usePinAvatarViewModel)

return function()
	-- upvalues: UsePinAvatarViewModelModule (copy), ReactModule (copy), PinAvatarViewModule (copy)
	return ReactModule.createElement(PinAvatarViewModule, (UsePinAvatarViewModelModule()))
end