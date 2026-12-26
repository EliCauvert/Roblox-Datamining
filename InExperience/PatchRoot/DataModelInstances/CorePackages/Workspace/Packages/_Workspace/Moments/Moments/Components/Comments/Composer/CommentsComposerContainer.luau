-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local CommentsComposerViewModule = require(script.Parent.CommentsComposerView)
local UseCommentsComposerViewModelModule = require(script.Parent.useCommentsComposerViewModel)

return function(p1)
	-- upvalues: UseCommentsComposerViewModelModule (copy), ReactModule (copy), CommentsComposerViewModule (copy)
	return ReactModule.createElement(CommentsComposerViewModule, (UseCommentsComposerViewModelModule(p1)))
end