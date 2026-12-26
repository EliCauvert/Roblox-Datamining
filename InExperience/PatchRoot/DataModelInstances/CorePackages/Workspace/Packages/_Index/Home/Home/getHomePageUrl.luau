-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	base = require(Parent.Http).Url.APIS_URL,
	path = require(Home.HomeConstants).ApiName
})

return function()
	-- upvalues: NewResult (copy)
	return NewResult()
end