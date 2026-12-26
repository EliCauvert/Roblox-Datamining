-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBuilderModule = require(Parent.UrlBuilder)
local UrlBase = UrlBuilderModule.UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local ExperienceGenreStoreTypesModule = require(script.Parent.ExperienceGenreStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function resolveMutatingNetwork(p1) --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

return {
	fetchExperienceGenre = function(UniverseId, p1, p2)
		-- upvalues: UrlBase (copy), ExperienceGenreStoreTypesModule (copy), FetchFunction (copy), UrlBuilderModule (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		local BaseUrl = p3.baseUrl or UrlBase.APIS
		local p4 = p1 or {}
		local Data = {
			universeId = UniverseId,
			genreTaxonomyVersion = p4.genreTaxonomyVersion or ExperienceGenreStoreTypesModule.DEFAULT_TAXONOMY_VERSION
		}
		
		if p4.includeGenreTaxonomyVersion then
			Data["responseOptions.includeGenreTaxonomyVersion"] = "true"
		end
		if p4.includeUpdateLockExpirationTime then
			Data["responseOptions.includeUpdateLockExpirationTime"] = "true"
		end
		if p4.includeVerificationState then
			Data["responseOptions.includeVerificationState"] = "true"
		end
		if p4.includeAppealState then
			Data["responseOptions.includeAppealState"] = "true"
		end
		if p4.includeCreatorSelectedGenre then
			Data["responseOptions.includeCreatorSelectedGenre"] = "true"
		end
		if p4.includeNotifyGenreChange then
			Data["responseOptions.includeNotifyGenreChange"] = "true"
		end
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "experience-genre.get",
			network = p3.network,
			url = UrlBuilderModule.UrlBuilder.addQueryString(BaseUrl .. "/experience-genre-api/v1/Creator/ExperienceGenre", Data),
			decode = function(p5)
				return p5
			end
		})))
	end,
	setExperienceGenre = function(Body, p1)
		-- upvalues: UrlBase (copy), ExperienceGenreStoreTypesModule (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local BaseUrl = (p1 or {}).baseUrl or UrlBase.APIS
		local Body1 = {
			universeId = Body.universeId,
			genre = Body.genre,
			genreTaxonomyVersion = Body.genreTaxonomyVersion or ExperienceGenreStoreTypesModule.DEFAULT_TAXONOMY_VERSION
		}
		
		if Body.responseOptions then
			Body1.responseOptions = Body.responseOptions
		end
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "experience-genre.set",
			network = resolveMutatingNetwork(p1),
			url = BaseUrl .. "/experience-genre-api/v1/Creator/ExperienceGenre",
			body = Body1,
			decode = function(p2)
				return p2
			end
		})))
	end
}