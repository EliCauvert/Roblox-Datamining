-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local CommentsPanelBodyViewModule = require(script.Parent.CommentsPanelBodyView)
local UseCommentsPanelBodyViewModelModule = require(script.Parent.useCommentsPanelBodyViewModel)

return function(p1)
	-- upvalues: UseCommentsPanelBodyViewModelModule (copy), ReactModule (copy), CommentsPanelBodyViewModule (copy)
	return ReactModule.createElement(CommentsPanelBodyViewModule, (UseCommentsPanelBodyViewModelModule(p1)))
end