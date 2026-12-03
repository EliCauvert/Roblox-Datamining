local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)
local SpinnableAvatarViewportViewModule = require(script.Parent.SpinnableAvatarViewportView)
local UseSpinnableAvatarViewportViewModelModule = require(script.Parent.useSpinnableAvatarViewportViewModel)

return function(p1)
	-- upvalues: UseSpinnableAvatarViewportViewModelModule (copy), ReactModule (copy), SpinnableAvatarViewportViewModule (copy)
	return ReactModule.createElement(SpinnableAvatarViewportViewModule, (UseSpinnableAvatarViewportViewModelModule(p1)))
end