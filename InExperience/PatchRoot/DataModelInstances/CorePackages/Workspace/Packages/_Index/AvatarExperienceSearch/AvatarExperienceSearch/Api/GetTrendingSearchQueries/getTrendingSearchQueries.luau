-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent
local HttpModule = require(Parent.Http)
local _ = require(Parent.LuauPolyfill)
local Url = HttpModule.Url

local function normalizeQueries(ResponseBody)
	if ResponseBody == nil or ResponseBody.error ~= nil or type(ResponseBody.queries) ~= "table" then
		return {}
	end
	local List = {}
	
	for _, Query in ResponseBody.queries do
		if type(Query) == "string" and Query ~= "" then
			table.insert(List, Query)
		end
	end
	return List
end

return function(Callback)
	-- upvalues: Url (copy), normalizeQueries (copy)
	local Post, Post2 = Callback(`{Url.CATALOG_URL}v1/topic/get-topics`, "POST", { postBody = "{}" })
	
	return Post:andThen(function(Result)
		-- upvalues: normalizeQueries (upval)
		return (normalizeQueries(Result.responseBody))
	end), Post2
end