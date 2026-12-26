-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local CommentRowViewModule = require(script.Parent.CommentRowView)
local UseCommentRowViewModelModule = require(script.Parent.useCommentRowViewModel)

return function(p1)
	-- upvalues: UseCommentRowViewModelModule (copy), ReactModule (copy), CommentRowViewModule (copy)
	return ReactModule.createElement(CommentRowViewModule, (UseCommentRowViewModelModule(p1)))
end