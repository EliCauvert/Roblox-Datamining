-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ApolloLink = require(script.Parent.Parent.core).ApolloLink
local _ = require(script.Parent.selectHttpOptionsAndBody)
local CreateHttpLinkFunction = require(script.Parent.createHttpLink).createHttpLink
local Meta = setmetatable({}, { __index = ApolloLink })
Meta.__index = Meta

function Meta.new(Options)
	-- upvalues: ApolloLink (copy), CreateHttpLinkFunction (copy), Meta (copy)
	if Options == nil then
		Options = {}
	end
	local Meta1 = setmetatable(ApolloLink.new(CreateHttpLinkFunction(Options).request), Meta)
	Meta1.options = Options
	
	return Meta1
end

return { HttpLink = Meta }