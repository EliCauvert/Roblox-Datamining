-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("HelpPage").Parent.React)
local CCLTouchHelpPageViewModule = require(script.Parent.CCLTouchHelpPageView)
local UseCCLTouchHelpPageViewModelModule = require(script.Parent.useCCLTouchHelpPageViewModel)

return function()
	-- upvalues: UseCCLTouchHelpPageViewModelModule (copy), ReactModule (copy), CCLTouchHelpPageViewModule (copy)
	return ReactModule.createElement(CCLTouchHelpPageViewModule, (UseCCLTouchHelpPageViewModelModule()))
end