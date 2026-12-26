-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local SaveAvatarFlowViewModule = require(script.Parent.SaveAvatarFlowView)
local UseSaveAvatarFlowViewModelModule = require(script.Parent.useSaveAvatarFlowViewModel)

return function(_)
	-- upvalues: UseSaveAvatarFlowViewModelModule (copy), ReactModule (copy), SaveAvatarFlowViewModule (copy)
	return ReactModule.createElement(SaveAvatarFlowViewModule, (UseSaveAvatarFlowViewModelModule()))
end