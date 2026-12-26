-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script:FindFirstAncestor("SearchResults").Parent
local PromiseModule = require(Parent.Promise)
local GetSduiClientPageScopeFunction = require(Parent.SduiCoreSystem).getSduiClientPageScope
local GetSduiApiStoreFunction = require(Parent.SduiSharedUtilities).getSduiApiStore
local SduiSearchGuidedPillScopeModule = require(script.Parent.SduiSearchGuidedPillScope)
local Fields = SduiSearchGuidedPillScopeModule.Fields

local function isBusy(p1)
	-- upvalues: GetSduiApiStoreFunction (copy)
	return GetSduiApiStoreFunction().isInFlight(p1)
end

local function nonEmptyString(DisplayName) --[[ Line: 50 | Recovered 2 calls inlined by the compiler ]]
	return if DisplayName == nil or DisplayName == "" then nil else DisplayName
end

local function readBoundSuggestions(Suggestions)
	-- upvalues: nonEmptyString (copy)
	local List = {}
	
	if Suggestions == nil then
		return List
	end
	for _, Suggestion in Suggestions do
		local Id = Suggestion.id
		local NonEmptyStringResult = nonEmptyString(Id)
		local DisplayName = Suggestion.displayName
		local NonEmptyStringResult1 = nonEmptyString(DisplayName)
		
		if NonEmptyStringResult ~= nil and string.match(NonEmptyStringResult, "^sug_%d+$") and NonEmptyStringResult1 ~= nil then
			table.insert(List, { id = NonEmptyStringResult, query = NonEmptyStringResult1 })
		end
	end
	return List
end

local function isKnownOption(p1, Id, p2): boolean
	-- upvalues: SduiSearchGuidedPillScopeModule (copy)
	if Id == "orig" then
		return true
	end
	local SuggestionsForRequest = SduiSearchGuidedPillScopeModule.getSuggestionsForRequest(p1)
	
	for _, Value in if SuggestionsForRequest == nil then p2 else SuggestionsForRequest do
		if Value.id == Id then
			return true
		end
	end
	return false
end

local function rollBack(ConfigKey, SelectedOption, GetResult) --[[ Line: 83 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetSduiClientPageScopeFunction (copy), Fields (copy)
	local SduiClientPageScope = GetSduiClientPageScopeFunction(ConfigKey)
	
	if SduiClientPageScope.get(Fields.SelectedPill) ~= SelectedOption then return end
	SduiClientPageScope.set(Fields.SelectedPill, GetResult)
	
	if GetResult == nil then
		SduiClientPageScope.set(Fields.Suggestions, nil)
	end
end

return {
	tapPill = function(p3)
		-- upvalues: GetSduiApiStoreFunction (copy), readBoundSuggestions (copy), GetSduiClientPageScopeFunction (copy), SduiSearchGuidedPillScopeModule (copy), Fields (copy), PromiseModule (copy), rollBack (copy)
		local ConfigKey = p3.configKey
		local SelectedOption = p3.selectedOption
		
		if GetSduiApiStoreFunction().isInFlight(ConfigKey) then
			return nil
		end
		local BoundSuggestions = readBoundSuggestions(p3.suggestions)
		local SduiClientPageScope = GetSduiClientPageScopeFunction(ConfigKey)
		local Flag = nil
		
		if SelectedOption == "orig" then
			Flag = true
		else
			local SuggestionsForRequest = SduiSearchGuidedPillScopeModule.getSuggestionsForRequest(ConfigKey)
			Flag = false
			
			for _, Value in if SuggestionsForRequest == nil then BoundSuggestions else SuggestionsForRequest do
				if Value.id == SelectedOption then
					Flag = true
					break
				end
			end
		end
		if Flag then
			local GetResult = SduiClientPageScope.get(Fields.SelectedPill)
			
			if typeof(GetResult) == "string" and GetResult == SelectedOption then
				return nil
			else
				SduiSearchGuidedPillScopeModule.freezeSuggestions(ConfigKey, BoundSuggestions)
				SduiClientPageScope.set(Fields.SelectedPill, SelectedOption)
				
				return GetSduiApiStoreFunction().refreshFromApi({ configKey = ConfigKey, loadTimer = p3.loadTimer }):andThen(function(Result)
					-- upvalues: SduiSearchGuidedPillScopeModule (upval), ConfigKey (copy), PromiseModule (upval)
					if Result == nil then
						SduiSearchGuidedPillScopeModule.clear(ConfigKey)
						
						return PromiseModule.reject("Guided pill refresh released")
					else
						return Result
					end
				end):catch(function(Err)
					-- upvalues: ConfigKey (copy), SelectedOption (copy), GetResult (copy), GetSduiClientPageScopeFunction (upval), Fields (upval), PromiseModule (upval), rollBack (upval)
					rollBack(ConfigKey, SelectedOption, GetResult)
					return PromiseModule.reject(Err)
				end)
			end
		else
			if p3.onUnknownOption then
				p3.onUnknownOption()
			end
			return nil
		end
	end,
	refreshFeed = function(p4)
		-- upvalues: GetSduiApiStoreFunction (copy), SduiSearchGuidedPillScopeModule (copy)
		if GetSduiApiStoreFunction().isInFlight(p4.configKey) then
			return nil
		else
			return GetSduiApiStoreFunction().refreshFromApi({ configKey = p4.configKey, loadTimer = p4.loadTimer }):andThen(function(Result)
				-- upvalues: SduiSearchGuidedPillScopeModule (upval), p4 (copy)
				if Result == nil then
					SduiSearchGuidedPillScopeModule.clear(p4.configKey)
				end
				return Result
			end):catch(function() end)
		end
	end
}