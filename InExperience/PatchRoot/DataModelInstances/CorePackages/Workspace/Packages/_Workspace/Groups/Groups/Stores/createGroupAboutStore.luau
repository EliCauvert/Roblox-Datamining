-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local DataHydrationModule = require(Parent.DataHydration)
local HttpClientModule = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(p1)
	-- upvalues: UrlBuilder (copy), DataHydrationModule (copy), HttpClientModule (copy)
	local Network = if p1 then p1.network else nil
	local Get = UrlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")
	local DataResolver = DataHydrationModule.createDataResolver({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataHydrationModule.createDataCache(),
		fetchFn = function(p2, _)
			-- upvalues: HttpClientModule (upval), Get (copy), Network (copy)
			return HttpClientModule.asPromise(HttpClientModule.fetch({
				method = "POST",
				analyticsKey = "profilePlatform.getCommunityAbout",
				url = Get(),
				body = {
					profileType = "Community",
					profileId = tonumber(p2),
					components = { { component = "About" } }
				},
				network = Network,
				decode = function(p3)
					if type(p3) ~= "table" then
						error("Profile Platform's About response isn't a JSON object")
					end
					local Components = p3.components
					
					return if Components and Components.About then Components.About else {}
				end
			}))
		end
	})
	
	return {
		getAbout = function(p2)
			-- upvalues: DataResolver (copy)
			return (DataResolver.getCachedItem(p2))
		end,
		fetchAbout = function(p2, p3)
			-- upvalues: DataResolver (copy)
			return if p3 then DataResolver.refetchItem(p2) else DataResolver.getAndFetchItem(p2)
		end,
		isFetching = DataResolver.isRequestInQueueOrInFlight,
		clear = DataResolver.clear,
		dispose = DataResolver.dispose
	}
end