-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Leaderboards = script:FindFirstAncestor("Leaderboards")
local Parent = Leaderboards.Parent
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	base = require(Parent.Http).Url.APIS_URL,
	path = require(Leaderboards.ExperienceLeaderboardSeeAllPage.Constants).Path
})

return function()
	-- upvalues: NewResult (copy)
	return NewResult()
end