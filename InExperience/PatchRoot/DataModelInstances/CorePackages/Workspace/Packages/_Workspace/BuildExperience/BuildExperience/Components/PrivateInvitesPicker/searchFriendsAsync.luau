-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return function(Input, Input1, p1, UserId)
	-- upvalues: Players (copy), PromiseModule (copy), UrlBase (copy), HttpService (copy), FetchFunction (copy), AsPromiseFunction (copy)
	local UserId1 = UserId
	
	if UserId1 == nil then
		local LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer == nil then
			return PromiseModule.reject("searchFriendsAsync: no local player")
		end
		UserId1 = LocalPlayer.UserId
	end
	local Formatted = string.format("%s/users/%d/friends/search?query=%s&limit=%d", UrlBase.FRIENDS, UserId1, HttpService:UrlEncode(Input), p1 or 20)
	
	if Input1 ~= nil and Input1 ~= "" then
		Formatted = string.format("%s&cursor=%s", Formatted, HttpService:UrlEncode(Input1))
	end
	return AsPromiseFunction((FetchFunction({
		method = "GET",
		analyticsKey = "build-experience.friends-search",
		url = Formatted,
		decode = function(p2)
			return p2
		end
	}))):andThen(function(Result)
		local Ids = {}
		
		for _, Value in Result and Result.PageItems or {} do
			local Number = if Value.id == nil then nil else tonumber(Value.id)
			
			if Number ~= nil then
				table.insert(Ids, Number)
			end
		end
		local NextCursor = Result and Result.NextCursor
		
		if NextCursor == "" then
			NextCursor = nil
		end
		return { ids = Ids, nextCursor = NextCursor }
	end)
end