-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent

return {
	name = "InlineLayout",
	exclude = { "_Index" },
	storyRoots = { Parent },
	mapStory = require(Parent1.MarkdownCore).StoryMiddleware,
	roact = require(Parent1.Dev.Roact)
}