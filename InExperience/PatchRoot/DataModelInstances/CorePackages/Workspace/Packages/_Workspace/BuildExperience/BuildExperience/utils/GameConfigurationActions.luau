-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydrationModule = require(Parent.DataHydration)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local UniverseSearchModule = require(Parent.DataHydration.UniverseSearch)
local UniverseActivationModule = require(Parent.DataHydration.UniverseActivation)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local GetBuildExperienceRefreshStoreModule = require(BuildExperience.Stores.GetBuildExperienceRefreshStore)
local RehydrateGameMetadataModule = require(BuildExperience.utils.rehydrateGameMetadata)
local FFlagBuildExperienceActionOutcomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local BuildExperienceSetAudiencesMaxRetries = game:DefineFastInt("BuildExperienceSetAudiencesMaxRetries", 3)
local BuildExperienceSetAudiencesRetryDelayMs = game:DefineFastInt("BuildExperienceSetAudiencesRetryDelayMs", 3000)
local BuildExperienceSecondActivateAfterSetAudiences = game:DefineFastFlag("BuildExperienceSecondActivateAfterSetAudiences", false)
local Debug = CreatorAgentChatModule.debug
local Configure = UrlBuilder.fromString("create:dashboard/creations/experiences/{universeId}/configure")
local ExperienceQuestionnaire = UrlBuilder.fromString("create:dashboard/creations/experiences/{universeId}/experience-questionnaire")

local function saveAndPublishPlace(p1)
	-- upvalues: Debug (copy), CreatorAgentChatModule (copy), HttpClientModule (copy)
	Debug.log("info", "GameConfigurationActions save_and_publish started", { placeId = p1.placeId })
	
	return HttpClientModule.asPromise((CreatorAgentChatModule.getCreatorAgentChatStore().sessionSaveAndPublish(p1)))
end

local function buildPublicAudiences(List)
	-- upvalues: UniverseActivationModule (copy)
	local List1 = {}
	
	for _, Value in List do
		if Value ~= UniverseActivationModule.Audience.Public and Value ~= UniverseActivationModule.Audience.Friends then
			table.insert(List1, Value)
		end
	end
	table.insert(List1, UniverseActivationModule.Audience.Public)
	
	return List1
end

local function updateCachedAudience(UniverseId, Audiences, IsActive)
	-- upvalues: UniverseConfigurationModule (copy)
	local PrivacyTypeForAudiences = UniverseConfigurationModule.getPrivacyTypeForAudiences(Audiences)
	local UniverseConfigurationStore = UniverseConfigurationModule.getUniverseConfigurationStore()
	UniverseConfigurationStore.updateConfiguration(UniverseId, {
		privacyType = PrivacyTypeForAudiences,
		audiences = Audiences
	})
	UniverseConfigurationStore.updateSummary(UniverseId, {
		isActive = IsActive,
		privacyType = PrivacyTypeForAudiences,
		audiences = Audiences
	})
end

local function hasPublicAudience(List): boolean --[[ Line: 146 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UniverseActivationModule (copy)
	return List ~= nil and table.find(List, UniverseActivationModule.Audience.Public) ~= nil
end

local function audienceFailure(p1, PublishResult)
	-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (copy)
	return {
		stage = "set_audience",
		errorMessage = if typeof(p1) == "table" and p1.errorMessage ~= nil then tostring(p1.errorMessage) else tostring(p1),
		publishResult = PublishResult,
		cause = if FFlagBuildExperienceActionOutcomeTelemetryModule then p1 else nil
	}
end

local function setAudiencesForPublish(UniverseActivationStore, UniverseId, Audiences)
	-- upvalues: buildPublicAudiences (copy), PromiseModule (copy), BuildExperienceSetAudiencesMaxRetries (copy), BuildExperienceSetAudiencesRetryDelayMs (copy), updateCachedAudience (copy), UniverseActivationModule (copy), Debug (copy), hasPublicAudience (copy)
	local PublicAudiences = buildPublicAudiences(Audiences)
	
	return PromiseModule.retryWithDelay(function()
		-- upvalues: UniverseActivationStore (copy), UniverseId (copy), PublicAudiences (copy)
		return UniverseActivationStore.setAudiences(UniverseId, PublicAudiences)
	end, BuildExperienceSetAudiencesMaxRetries, BuildExperienceSetAudiencesRetryDelayMs / 1000):andThen(function(Result)
		-- upvalues: updateCachedAudience (upval), UniverseId (copy), UniverseActivationModule (upval), Debug (upval), PromiseModule (upval), hasPublicAudience (upval)
		updateCachedAudience(UniverseId, Result.audiences, true)
		local Audiences = Result.audiences
		
		if hasPublicAudience(Audiences) then
			return Result
		else
			Debug.log("warn", "GameConfigurationActions set audience missing Public", { universeId = UniverseId })
			
			return PromiseModule.reject({
				errorMessage = "setAudiences did not return a Public audience"
			})
		end
	end)
end

return {
	PublishFailureStage = { SetAudience = "set_audience" },
	getCreatorHubConfigureUrl = function(UniverseId)
		-- upvalues: Configure (copy)
		return Configure({ universeId = UniverseId })
	end,
	getCreatorHubAnalyticsUrl = function(UniverseId, p1, RangeType)
		-- upvalues: UrlBuilder (copy)
		local AddQueryStringResult = UrlBuilder.fromString(`create:dashboard/creations/experiences/\{universeId}/{p1}`)({ universeId = UniverseId })
		
		if RangeType ~= nil then
			AddQueryStringResult = UrlBuilder.addQueryString(AddQueryStringResult, { rangeType = RangeType })
		end
		return AddQueryStringResult
	end,
	publishExperience = function(p1)
		-- upvalues: saveAndPublishPlace (copy), UniverseActivationModule (copy), setAudiencesForPublish (copy), PromiseModule (copy), audienceFailure (copy), Debug (copy), BuildExperienceSecondActivateAfterSetAudiences (copy), RehydrateGameMetadataModule (copy)
		local Promise = nil
		
		local function publishPlace()
			-- upvalues: saveAndPublishPlace (upval), p1 (copy)
			return saveAndPublishPlace({
				placeId = p1.placeId,
				title = p1.title,
				description = p1.description
			})
		end
		
		if p1.isActive then
			local UniverseActivationStore = UniverseActivationModule.getUniverseActivationStore()
			Promise = saveAndPublishPlace({
				placeId = p1.placeId,
				title = p1.title,
				description = p1.description
			}):andThen(function(Result)
				-- upvalues: setAudiencesForPublish (upval), UniverseActivationStore (copy), p1 (copy), PromiseModule (upval), audienceFailure (upval)
				return setAudiencesForPublish(UniverseActivationStore, p1.universeId, p1.audiences):andThen(function()
					-- upvalues: Result (copy)
					return Result
				end, function(p2)
					-- upvalues: PromiseModule (upval), audienceFailure (upval), Result (copy)
					return PromiseModule.reject((audienceFailure(p2, Result)))
				end)
			end)
		else
			local UniverseActivationStore1 = UniverseActivationModule.getUniverseActivationStore()
			Debug.log("info", "GameConfigurationActions publish activate-and-set-audience started", { universeId = p1.universeId, placeId = p1.placeId })
			
			local function setPublicAudience()
				-- upvalues: setAudiencesForPublish (upval), UniverseActivationStore1 (copy), p1 (copy), BuildExperienceSecondActivateAfterSetAudiences (upval), Debug (upval)
				return setAudiencesForPublish(UniverseActivationStore1, p1.universeId, p1.audiences):andThen(function()
					-- upvalues: BuildExperienceSecondActivateAfterSetAudiences (upval), UniverseActivationStore1 (upval), p1 (upval), Debug (upval)
					if BuildExperienceSecondActivateAfterSetAudiences then
						return UniverseActivationStore1.activate(p1.universeId):catch(function(Err)
							-- upvalues: Debug (upval), p1 (upval)
							Debug.log("warn", "GameConfigurationActions second activate failed", { error = tostring(Err), universeId = p1.universeId })
						end)
					else
						return nil
					end
				end)
			end
			
			Promise = UniverseActivationStore1.activate(p1.universeId):andThen(function()
				-- upvalues: publishPlace (copy)
				return publishPlace()
			end):andThen(function(Result)
				-- upvalues: setAudiencesForPublish (upval), UniverseActivationStore1 (copy), p1 (copy), BuildExperienceSecondActivateAfterSetAudiences (upval), Debug (upval), PromiseModule (upval), audienceFailure (upval)
				return setAudiencesForPublish(UniverseActivationStore1, p1.universeId, p1.audiences):andThen(function()
					-- upvalues: BuildExperienceSecondActivateAfterSetAudiences (upval), UniverseActivationStore1 (upval), p1 (upval), Debug (upval)
					if BuildExperienceSecondActivateAfterSetAudiences then
						return UniverseActivationStore1.activate(p1.universeId):catch(function(Err)
							-- upvalues: Debug (upval), p1 (upval)
							Debug.log("warn", "GameConfigurationActions second activate failed", { error = tostring(Err), universeId = p1.universeId })
						end)
					else
						return nil
					end
				end):andThen(function()
					-- upvalues: Result (copy)
					return Result
				end, function(p2)
					-- upvalues: PromiseModule (upval), audienceFailure (upval), Result (copy)
					return PromiseModule.reject((audienceFailure(p2, Result)))
				end)
			end)
		end
		return Promise:finally(function()
			-- upvalues: RehydrateGameMetadataModule (upval), p1 (copy), Promise (ref)
			RehydrateGameMetadataModule(p1.universeId)
			
			return Promise
		end)
	end,
	getExperienceQuestionnaireUrl = function(UniverseId)
		-- upvalues: ExperienceQuestionnaire (copy)
		return ExperienceQuestionnaire({ universeId = UniverseId })
	end,
	saveAndPublishPlace = saveAndPublishPlace,
	archiveGame = function(UniverseId)
		-- upvalues: Debug (copy), UniverseConfigurationModule (copy), UniverseSearchModule (copy), GetBuildExperienceRefreshStoreModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), PromiseModule (copy)
		Debug.log("info", "GameConfigurationActions archive started", { universeId = UniverseId })
		
		return UniverseConfigurationModule.getUniverseConfigurationStore().patchConfiguration(UniverseId, { isArchived = true }):andThen(function()
			-- upvalues: Debug (upval), UniverseId (copy), UniverseSearchModule (upval), GetBuildExperienceRefreshStoreModule (upval)
			Debug.log("info", "GameConfigurationActions archive succeeded", { universeId = UniverseId })
			UniverseSearchModule.getUniverseSearchStore().invalidateAll()
			GetBuildExperienceRefreshStoreModule().bumpRefreshTick()
		end):catch(function(Err)
			-- upvalues: Debug (upval), UniverseId (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), PromiseModule (upval)
			Debug.log("warn", "GameConfigurationActions archive failed", { error = tostring(Err), universeId = UniverseId })
			
			if not FFlagBuildExperienceActionOutcomeTelemetryModule then return end
			return PromiseModule.reject(Err)
		end)
	end,
	updateCachedAudience = updateCachedAudience,
	updateTitleDescription = function(UniverseId, Name, Description)
		-- upvalues: Debug (copy), UniverseConfigurationModule (copy), UniverseSearchModule (copy), DataHydrationModule (copy)
		Debug.log("info", "GameConfigurationActions title and description update started", { universeId = UniverseId })
		
		return UniverseConfigurationModule.getUniverseConfigurationStore().patchConfiguration(UniverseId, { name = Name, description = Description }):andThen(function(Result)
			-- upvalues: UniverseSearchModule (upval), UniverseId (copy), Name (copy), Description (copy), DataHydrationModule (upval), Debug (upval)
			UniverseSearchModule.getUniverseSearchStore().updateSearchItem(UniverseId, { name = Name, description = Description })
			local GameInfoStore = DataHydrationModule.Game.getGameInfoStore(false)
			
			if GameInfoStore.updateGameInfo == nil then
				Debug.log("warn", "GameConfigurationActions updateGameInfo unavailable", {
					source = "updateTitleDescription",
					universeId = UniverseId
				})
				
				return Result
			else
				GameInfoStore.updateGameInfo(tostring(UniverseId), { name = Name, description = Description })
				
				return Result
			end
		end)
	end
}