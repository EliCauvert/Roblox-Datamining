local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent
local SearchSduiMapperModule = require(Parent.OmniFeedSduiMapper.SearchSduiMapper)
local GetSquadsFacadeModule = require(Parent.Squads.getSquadsFacade)
local LandingRequestModule = require(SearchLanding.landingRequest)
local ToSearchFeedModule = require(SearchLanding.toSearchFeed)

local function recordsOf(p1)
	local t = {}
	local t1 = {}
	
	if typeof(p1.sorts) ~= "table" then
		return t, t1
	end
	for _, sort in p1.sorts do
		local v1 = if typeof(sort) == "table" then sort else nil
		local Games = if v1 == nil or v1.contentType ~= "Game" then nil else v1.games
		
		if typeof(Games) == "table" then
			for _, _game in Games do
				local Number = if typeof(_game) == "table" then tonumber(_game.universeId) else nil
				local RootPlaceId = if typeof(_game) == "table" then _game.rootPlaceId else nil
				
				if Number ~= nil and (typeof(RootPlaceId) == "number" or typeof(RootPlaceId) == "string") then
					local Text = tostring(Number)
					t[Text] = {
						id = Number,
						name = if typeof(_game.name) == "string" then _game.name else nil,
						rootPlaceId = RootPlaceId,
						playerCount = if typeof(_game.playerCount) == "number" then _game.playerCount else nil
					}
					
					if typeof(_game.totalUpVotes) == "number" and typeof(_game.totalDownVotes) == "number" then
						t1[Text] = {
							upVotes = _game.totalUpVotes,
							downVotes = _game.totalDownVotes
						}
					end
				end
			end
		end
	end
	return t, t1
end

return {
	dataKey = function(_): string
		return "SearchLanding"
	end,
	requestFields = function(_, _)
		-- upvalues: GetSquadsFacadeModule (copy), LandingRequestModule (copy)
		local SquadsFacadeModule = GetSquadsFacadeModule()
		LandingRequestModule.get().noteRequested(SquadsFacadeModule.getPartyId(false) or "")
		
		return {
			surface = if SquadsFacadeModule.getIsInParty(false) then "party" else nil
		}
	end,
	beforePageBuild = function(p2, _, p3)
		-- upvalues: recordsOf (copy), LandingRequestModule (copy), Parent (copy)
		local RecordsOfResult, RecordsOfResult2 = recordsOf(p2)
		
		if not p3 then
			LandingRequestModule.get().noteApplied()
		end
		local GetResult = require(Parent.Games.Generated.DataStores.GameInfoDataStore).get()
		local GetResult1 = require(Parent.Games.Generated.DataStores.VotesDataStore).get()
		
		if p3 then
			GetResult.fillMany(RecordsOfResult)
			GetResult1.fillMany(RecordsOfResult2)
			
			return
		else
			GetResult.updateMany(RecordsOfResult, false)
			GetResult1.updateMany(RecordsOfResult2, false)
		end
	end,
	buildEntry = function(Callback, _)
		-- upvalues: ToSearchFeedModule (copy), SearchSduiMapperModule (copy)
		local CallbackResult = Callback(false)
		local SearchFeedModule = if CallbackResult then ToSearchFeedModule(CallbackResult) else nil
		
		return if SearchFeedModule then SearchSduiMapperModule(SearchFeedModule, "DISPLAY_LOCATION_SEARCH_LANDING") else nil
	end,
	onEntryFailed = function(_, _) end
}