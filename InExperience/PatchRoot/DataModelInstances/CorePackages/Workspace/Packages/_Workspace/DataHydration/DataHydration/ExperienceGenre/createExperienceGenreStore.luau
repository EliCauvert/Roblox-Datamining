-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.HttpClient)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchExperienceGenreModule = require(script.Parent.fetchExperienceGenre)
local SyncExperienceGenreToGameInfoFunction = require(script.Parent.syncExperienceGenreToGameInfo).syncExperienceGenreToGameInfo
local _ = require(script.Parent.ExperienceGenreStoreTypes)
local Set = {
	includeGenreTaxonomyVersion = true,
	includeUpdateLockExpirationTime = true,
	includeVerificationState = true,
	includeAppealState = true,
	includeCreatorSelectedGenre = true,
	includeNotifyGenreChange = true
}

return function(p1)
	-- upvalues: Set (copy), CreateSingleEntityResolverModule (copy), FetchExperienceGenreModule (copy), SyncExperienceGenreToGameInfoFunction (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local DefaultGetOptions = p2.defaultGetOptions or Set
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchExperienceGenreModule (upval), DefaultGetOptions (copy), Data (copy)
		return FetchExperienceGenreModule.fetchExperienceGenre(p3, DefaultGetOptions, Data)
	end)
	
	return {
		getExperienceGenre = SingleEntityResolverModule.get,
		fetchExperienceGenre = SingleEntityResolverModule.fetch,
		getAndFetchExperienceGenre = SingleEntityResolverModule.getAndFetch,
		setExperienceGenre = function(p3)
			-- upvalues: FetchExperienceGenreModule (upval), Data (copy), SingleEntityResolverModule (copy), SyncExperienceGenreToGameInfoFunction (upval)
			return FetchExperienceGenreModule.setExperienceGenre(p3, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy), SyncExperienceGenreToGameInfoFunction (upval)
				SingleEntityResolverModule.update(p3.universeId, Result)
				SyncExperienceGenreToGameInfoFunction(p3.universeId, nil, Result.genre)
				
				return Result
			end)
		end,
		updateExperienceGenre = SingleEntityResolverModule.update,
		clear = SingleEntityResolverModule.clear,
		dispose = SingleEntityResolverModule.dispose
	}
end