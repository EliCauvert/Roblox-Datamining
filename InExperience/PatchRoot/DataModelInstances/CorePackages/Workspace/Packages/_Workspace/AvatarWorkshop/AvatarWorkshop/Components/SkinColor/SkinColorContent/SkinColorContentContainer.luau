-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local _ = require(script.Parent.SkinColorContentTypes)
local SkinColorContentViewModule = require(script.Parent.SkinColorContentView)
local UseSkinColorContentViewModelModule = require(script.Parent.useSkinColorContentViewModel)

return function(p1)
	-- upvalues: UseSkinColorContentViewModelModule (copy), ReactModule (copy), SkinColorContentViewModule (copy)
	return ReactModule.createElement(SkinColorContentViewModule, (UseSkinColorContentViewModelModule(p1)))
end