-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local HttpService = game:GetService("HttpService")
local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent
local FFlagUserProfileBetterErrorsModule = require(GraphQLServer.Flags.FFlagUserProfileBetterErrors)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FFlagUserProfileMergeCachedNames = require(Parent.SharedFlags).FFlagUserProfileMergeCachedNames
local FIntUserProfileStoreBatchSize = require(Parent.SharedFlags).FIntUserProfileStoreBatchSize
local PlatformProfileRequestModule = require(GraphQLServer.PlatformProfileRequest)
local FillRequestedNamesModule = require(GraphQLServer.fillRequestedNames)
local _ = require(Parent.LuauPolyfill)
local UrlBuilderModule = require(Parent.UrlBuilder)
local PromiseModule = require(Parent.Promise)
local FetchModule = require(Parent.Fetch)
local Url = require(Parent.Http).Url
local UrlBuilder = UrlBuilderModule.UrlBuilder
local GraphQLError = require(Parent.GraphQL).GraphQLError
local Fetch = FetchModule.fetch
local Response = FetchModule.Response
local _ = require(script.Parent.Parent.generatedTypes)
local v1 = UrlBuilder.new({
	path = "user-profile-api/v1/user/profiles/get-profiles",
	base = Url.APIS_URL
})()

local function fetchProfilesByIds(Entry, Fields, p1)
	-- upvalues: Fetch (copy), PromiseModule (copy), FFlagUserProfilePlatformProfile (copy), FIntUserProfileStoreBatchSize (copy), fetchProfilesByIds (copy), PlatformProfileRequestModule (copy), v1 (copy), HttpService (copy), FFlagUserProfileBetterErrorsModule (copy), Response (copy), GraphQLError (copy), FFlagUserProfileMergeCachedNames (copy), FillRequestedNamesModule (copy)
	local Fetch1 = if p1 then p1 else Fetch
	
	return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
		-- upvalues: FFlagUserProfilePlatformProfile (upval), Entry (copy), FIntUserProfileStoreBatchSize (upval), fetchProfilesByIds (upval), Fields (copy), Fetch1 (copy), PlatformProfileRequestModule (upval), v1 (upval), HttpService (upval), FFlagUserProfileBetterErrorsModule (upval), Response (upval), GraphQLError (upval), FFlagUserProfileMergeCachedNames (upval), FillRequestedNamesModule (upval)
		if FFlagUserProfilePlatformProfile and FIntUserProfileStoreBatchSize < #Entry then
			local List = {}
			
			for i = 1, #Entry, FIntUserProfileStoreBatchSize do
				local UserIds = {}
				
				for i1 = i, math.min(i + FIntUserProfileStoreBatchSize - 1, #Entry) do
					table.insert(UserIds, Entry[i1])
				end
				for _, Value in fetchProfilesByIds(UserIds, Fields, Fetch1):expect() do
					table.insert(List, Value)
				end
			end
			Callback(List)
		else
			local v2 = Fetch1(v1, {
				method = "POST",
				body = HttpService:JSONEncode({
					UserIds = Entry,
					Fields = Fields,
					includePlatformProfile = if FFlagUserProfilePlatformProfile and PlatformProfileRequestModule.hasPlatformFields(Fields) then true else nil
				}),
				headers = {
					["Content-Type"] = "application/json",
					Accept = "application/json"
				}
			}):catch(function(Err)
				-- upvalues: FFlagUserProfileBetterErrorsModule (upval), Response (upval)
				if FFlagUserProfileBetterErrorsModule then
					local v3 = Response.error()
					v3.statusText = Err.message
					
					return v3
				else
					return Response.error()
				end
			end):expect()
			
			if v2.ok then
				local v3 = v2:json():catch(function()
					return nil
				end):expect()
				
				if not v2 then
					Callback1(GraphQLError.new(`Failed to decode HTTP response as JSON for user matching id: {Entry[1]}`))
					
					return
				end
				local ProfileDetails = v3.profileDetails
				
				if FFlagUserProfilePlatformProfile then
					ProfileDetails = PlatformProfileRequestModule.normalizeProfiles(ProfileDetails, Fields)
				end
				if FFlagUserProfileMergeCachedNames then
					ProfileDetails = FillRequestedNamesModule(ProfileDetails, Fields)
				end
				Callback(ProfileDetails)
			elseif FFlagUserProfileBetterErrorsModule then
				Callback1(GraphQLError.new(v2.statusText, nil, nil, nil, nil, {
					extensions = { status = v2.status, statusText = v2.statusText }
				}))
			else
				Callback1(GraphQLError.new(`Failed to fetch user profiles. Error code: {v2.status}`))
			end
		end
	end)
end

return { fetchProfilesByIds = fetchProfilesByIds }