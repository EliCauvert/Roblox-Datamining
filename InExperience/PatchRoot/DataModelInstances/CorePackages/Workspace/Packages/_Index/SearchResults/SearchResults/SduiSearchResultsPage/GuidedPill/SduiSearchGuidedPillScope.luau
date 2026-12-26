-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local GetSduiClientPageScopeFunction = require(script:FindFirstAncestor("SearchResults").Parent.SduiCoreSystem).getSduiClientPageScope
local Fields = {
	SelectedPill = "selectedPill",
	Suggestions = "suggestions"
}

local function isOptionId(GetResult): boolean --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	return typeof(GetResult) == "string" and GetResult ~= ""
end

return {
	Fields = Fields,
	clear = function(p1)
		-- upvalues: GetSduiClientPageScopeFunction (copy), Fields (copy)
		local SduiClientPageScope = GetSduiClientPageScopeFunction(p1)
		SduiClientPageScope.set(Fields.SelectedPill, nil)
		SduiClientPageScope.set(Fields.Suggestions, nil)
	end,
	getSelectedOptionForRequest = function(p1)
		-- upvalues: GetSduiClientPageScopeFunction (copy), Fields (copy), isOptionId (copy)
		local GetResult = GetSduiClientPageScopeFunction(p1).get(Fields.SelectedPill)
		local IsOptionId: boolean = isOptionId(GetResult)
		
		return if IsOptionId then GetResult else nil
	end,
	freezeSuggestions = function(p1, p2)
		-- upvalues: GetSduiClientPageScopeFunction (copy), Fields (copy)
		local SduiClientPageScope = GetSduiClientPageScopeFunction(p1)
		
		if #p2 ~= 0 and SduiClientPageScope.get(Fields.Suggestions) == nil then
			SduiClientPageScope.set(Fields.Suggestions, p2)
		end
	end,
	getSuggestionsForRequest = function(p1)
		-- upvalues: GetSduiClientPageScopeFunction (copy), Fields (copy)
		return GetSduiClientPageScopeFunction(p1).get(Fields.Suggestions)
	end
}