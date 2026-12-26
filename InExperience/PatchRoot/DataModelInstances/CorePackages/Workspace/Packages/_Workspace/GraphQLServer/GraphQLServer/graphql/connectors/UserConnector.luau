-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local _ = require(Parent.LuauPolyfill)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.Parent.generatedTypes)
local PromiseModule = require(Parent.Promise)
local GraphQLError = require(Parent.GraphQL).GraphQLError
local Fetch = require(Parent.Fetch).fetch
local Response = require(Parent.Fetch).Response
local NewUrlBuilder = UrlBuilder.new({ path = "users/{id}", base = UrlBase.new("users", 1) })

local function findUserById(Id, p1)
	-- upvalues: Fetch (copy), PromiseModule (copy), NewUrlBuilder (copy), Response (copy), GraphQLError (copy)
	local Fetch1 = if p1 then p1 else Fetch
	
	return PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
		-- upvalues: NewUrlBuilder (upval), Id (copy), Fetch1 (copy), Response (upval), GraphQLError (upval)
		local v1 = Fetch1(NewUrlBuilder({ id = Id }), { method = "GET" }):catch(function()
			-- upvalues: Response (upval)
			return Response.error()
		end):expect()
		
		if not v1.ok then
			Callback(GraphQLError.new(string.format("Failed to find user matching id: %s.", Id)))
			
			return
		end
		local v2 = v1:json():catch(function()
			return nil
		end):expect()
		
		if v2 then
			Callback1({ id = tostring(v2.id), displayName = v2.displayName })
		else
			Callback(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for user matching id: %s.", Id)))
		end
	end)
end

return {
	findUserById = findUserById,
	findMe = function(p1, p2)
		-- upvalues: Players (copy), PromiseModule (copy), GraphQLError (copy), findUserById (copy)
		local LocalPlayer = if p2 then p2 else Players.LocalPlayer
		
		if LocalPlayer then
			return findUserById(tostring(LocalPlayer.UserId), p1)
		else
			return PromiseModule.reject(GraphQLError.new("LocalPlayer not found"))
		end
	end
}