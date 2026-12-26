-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent

return {
	name = "MarkdownCore",
	exclude = { "_Index" },
	storyRoots = { Parent },
	mapStory = require(Parent.StoryMiddleware),
	roact = require(Parent.Parent.Dev.Roact)
}