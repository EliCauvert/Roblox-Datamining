-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("VirtualEvents").Parent.React)
local PushUpsellPromptViewModule = require(script.Parent.PushUpsellPromptView)
local UsePushUpsellPromptViewModelModule = require(script.Parent.usePushUpsellPromptViewModel)

return function(p1)
	-- upvalues: UsePushUpsellPromptViewModelModule (copy), ReactModule (copy), PushUpsellPromptViewModule (copy)
	return ReactModule.createElement(PushUpsellPromptViewModule, (UsePushUpsellPromptViewModelModule(p1)))
end