-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local ReactModule = require(ChatUIPrimitives.Parent.React)
local ChatInputBarViewModule = require(ChatUIPrimitives.Components.ChatInputBar.ChatInputBarView)
local UseMessageComposerViewModelModule = require(script.Parent.useMessageComposerViewModel)

return function(p1)
	-- upvalues: UseMessageComposerViewModelModule (copy), ReactModule (copy), ChatInputBarViewModule (copy)
	return ReactModule.createElement(ChatInputBarViewModule, (UseMessageComposerViewModelModule(p1)))
end