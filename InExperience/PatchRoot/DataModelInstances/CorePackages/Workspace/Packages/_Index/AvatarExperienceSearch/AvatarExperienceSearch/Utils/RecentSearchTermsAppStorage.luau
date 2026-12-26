-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local GetLocalUserIdModule = require(script.Parent.getLocalUserId)
local GetAutocompleteQueryKeyModule = require(script.Parent.getAutocompleteQueryKey)
local GetFIntAXMaxRecentSearchTermsModule = require(script:FindFirstAncestor("AvatarExperienceSearch").Flags.GetFIntAXMaxRecentSearchTerms)
local AppStorageService = game:GetService("AppStorageService")

local function getMockAppStorageService()
	return {
		storage = {},
		GetItem = function(p1, p2)
			return p1.storage[p2]
		end,
		SetItem = function(p1, p2, Json)
			p1.storage[p2] = Json
		end,
		Flush = function(_) end
	}
end

if not game:GetEngineFeature("AXMarketplaceRecentSearchesStorageKey") then
	AppStorageService = getMockAppStorageService()
end
local function getUserId() --[[ Line: 42 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: GetLocalUserIdModule (copy), Players (copy)
	return GetLocalUserIdModule(Players) or "defaultUserId"
end

local function getTerms()
	-- upvalues: GetLocalUserIdModule (copy), Players (copy), AppStorageService (ref), HttpService (copy), getUserId (copy)
	local UserId = getUserId()
	local AXMarketplaceRecentSearchesItem = AppStorageService:GetItem("AXMarketplaceRecentSearches") or "{}"
	local Terms = {}
	pcall(function()
		-- upvalues: HttpService (upval), AXMarketplaceRecentSearchesItem (copy), UserId (copy), Terms (ref)
		local Data = HttpService:JSONDecode(AXMarketplaceRecentSearchesItem)
		
		if Data.userId == UserId then
			Terms = Data.terms or {}
		end
	end)
	
	return Terms
end

local function removeTerm(Text: string)
	-- upvalues: getTerms (copy)
	local Terms = getTerms()
	
	for i, Term in Terms do
		if string.lower(Term) == string.lower(Text) then
			table.remove(Terms, i)
			
			return Terms
		end
	end
	return Terms
end

local function saveTerms(List)
	-- upvalues: GetLocalUserIdModule (copy), Players (copy), HttpService (copy), AppStorageService (ref), getUserId (copy)
	local UserId = getUserId()
	pcall(function()
		-- upvalues: HttpService (upval), UserId (copy), List (copy), AppStorageService (upval)
		AppStorageService:SetItem("AXMarketplaceRecentSearches", (HttpService:JSONEncode({ userId = UserId, terms = List })))
		AppStorageService:Flush()
	end)
end

return {
	__mockAppStorageService = function(p1)
		-- upvalues: AppStorageService (ref), getMockAppStorageService (copy)
		AppStorageService = if p1 then p1 else getMockAppStorageService()
	end,
	clearTerms = function()
		-- upvalues: AppStorageService (ref)
		AppStorageService:SetItem("AXMarketplaceRecentSearches", "{}")
		AppStorageService:Flush()
	end,
	getTerms = function()
		-- upvalues: getTerms (copy)
		return (getTerms())
	end,
	removeTerm = function(p1)
		-- upvalues: getTerms (copy), removeTerm (copy), GetLocalUserIdModule (copy), Players (copy), HttpService (copy), AppStorageService (ref), getUserId (copy)
		if p1 == nil or p1 == "" then
			return (getTerms())
		else
			local RemoveTermResult = removeTerm(p1)
			local UserId = getUserId()
			pcall(function()
				-- upvalues: HttpService (upval), UserId (copy), RemoveTermResult (copy), AppStorageService (upval)
				AppStorageService:SetItem("AXMarketplaceRecentSearches", (HttpService:JSONEncode({ userId = UserId, terms = RemoveTermResult })))
				AppStorageService:Flush()
			end)
			
			return RemoveTermResult
		end
	end,
	addTerm = function(p1)
		-- upvalues: getTerms (copy), removeTerm (copy), GetFIntAXMaxRecentSearchTermsModule (copy), GetLocalUserIdModule (copy), Players (copy), HttpService (copy), AppStorageService (ref), getUserId (copy)
		if p1 == nil or p1 == "" then
			return (getTerms())
		end
		local RemoveTermResult = removeTerm(p1)
		table.insert(RemoveTermResult, 1, p1)
		
		if GetFIntAXMaxRecentSearchTermsModule() < #RemoveTermResult then
			table.remove(RemoveTermResult)
		end
		local UserId = getUserId()
		pcall(function()
			-- upvalues: HttpService (upval), UserId (copy), RemoveTermResult (copy), AppStorageService (upval)
			AppStorageService:SetItem("AXMarketplaceRecentSearches", (HttpService:JSONEncode({ userId = UserId, terms = RemoveTermResult })))
			AppStorageService:Flush()
		end)
		
		return RemoveTermResult
	end,
	findTermsForQuery = function(Text: string)
		-- upvalues: getTerms (copy)
		local Terms = getTerms()
		
		if Text == nil or Text == "" then
			return Terms
		end
		local List = {}
		
		for _, Term in Terms do
			if string.lower((string.sub(Term, 1, (string.len(Text))))) == string.lower(Text) then
				table.insert(List, Term)
			end
		end
		return List
	end,
	findTermsForAutocompleteKey = function(Segment)
		-- upvalues: getTerms (copy), GetAutocompleteQueryKeyModule (copy)
		local Terms = getTerms()
		
		if Segment == nil or Segment == "" then
			return Terms
		end
		local List = {}
		
		for _, Term in Terms do
			local AutocompleteQueryKeyModule: string = GetAutocompleteQueryKeyModule(Term)
			
			if AutocompleteQueryKeyModule and string.sub(AutocompleteQueryKeyModule, 1, #Segment) == Segment then
				table.insert(List, Term)
			end
		end
		return List
	end
}