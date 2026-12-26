-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local MomentShareCardViewModule = require(script.Parent.MomentShareCardView)
local UseMomentShareCardViewModelModule = require(script.Parent.useMomentShareCardViewModel)

return function(p1)
	-- upvalues: UseMomentShareCardViewModelModule (copy), ReactModule (copy), MomentShareCardViewModule (copy)
	return ReactModule.createElement(MomentShareCardViewModule, (UseMomentShareCardViewModelModule(p1)))
end