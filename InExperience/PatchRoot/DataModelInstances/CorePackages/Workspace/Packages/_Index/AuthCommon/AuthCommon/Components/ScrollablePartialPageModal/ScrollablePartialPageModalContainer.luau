-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AuthCommon").Parent.React)
local ScrollablePartialPageModalViewModule = require(script.Parent.ScrollablePartialPageModalView)
local UseScrollablePartialPageModalViewModelModule = require(script.Parent.useScrollablePartialPageModalViewModel)

return function(p1)
	-- upvalues: UseScrollablePartialPageModalViewModelModule (copy), ReactModule (copy), ScrollablePartialPageModalViewModule (copy)
	return ReactModule.createElement(ScrollablePartialPageModalViewModule, (UseScrollablePartialPageModalViewModelModule(p1)))
end