-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local CommentsListViewModule = require(script.Parent.CommentsListView)
local UseCommentsListViewModelModule = require(script.Parent.useCommentsListViewModel)

return function(p1)
	-- upvalues: UseCommentsListViewModelModule (copy), ReactModule (copy), CommentsListViewModule (copy)
	return ReactModule.createElement(CommentsListViewModule, (UseCommentsListViewModelModule(p1)))
end