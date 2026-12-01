local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local _ = require(script.Parent.SkinColorContentTypes)
local SkinColorContentViewModule = require(script.Parent.SkinColorContentView)
local UseSkinColorContentViewModelModule = require(script.Parent.useSkinColorContentViewModel)

return function(p1)
	-- upvalues: UseSkinColorContentViewModelModule (copy), ReactModule (copy), SkinColorContentViewModule (copy)
	return ReactModule.createElement(SkinColorContentViewModule, (UseSkinColorContentViewModelModule(p1)))
end