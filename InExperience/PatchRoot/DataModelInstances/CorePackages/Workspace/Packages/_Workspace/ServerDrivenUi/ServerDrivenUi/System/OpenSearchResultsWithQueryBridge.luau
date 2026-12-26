-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Signal = require(Parent.AppCommonLib).Signal
local FFlagLuaAppSduiSearchAutocomplete = require(Parent.SharedFlags).FFlagLuaAppSduiSearchAutocomplete
local NewSignal = Signal.new()
local List = {}

local function connectAutocompleteHost(ConfirmSearch, SuggestionClicked)
	-- upvalues: List (copy)
	local Data = {
		confirmSearch = ConfirmSearch,
		suggestionClicked = SuggestionClicked
	}
	table.insert(List, Data)
	
	return {
		disconnect = function(_)
			-- upvalues: List (upval), Data (copy)
			local FoundIndex: number? = table.find(List, Data)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	}
end

local function runSuggestionClicked(p1, p2, p3, p4)
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		local SuggestionClickedFunction = List[i].suggestionClicked
		
		if SuggestionClickedFunction and SuggestionClickedFunction(p1, p2, p3, p4) then break end
	end
end

return {
	run = function(p5, p6, Enabled, p7)
		-- upvalues: FFlagLuaAppSduiSearchAutocomplete (copy), List (copy), NewSignal (copy)
		if not FFlagLuaAppSduiSearchAutocomplete then
			NewSignal:fire(p5, p6)
			
			return
		end
		if Enabled and p7 then
			for i = #List, 1, -1 do
				if List[i].confirmSearch(p5, p7) then return end
			end
		end
		NewSignal:fire(p5, p6, Enabled == true, p7)
	end,
	connect = function(p8)
		-- upvalues: NewSignal (copy)
		return NewSignal:connect(p8)
	end,
	connectAutocompleteHost = if FFlagLuaAppSduiSearchAutocomplete then connectAutocompleteHost else nil,
	runSuggestionClicked = if FFlagLuaAppSduiSearchAutocomplete then runSuggestionClicked else nil
}