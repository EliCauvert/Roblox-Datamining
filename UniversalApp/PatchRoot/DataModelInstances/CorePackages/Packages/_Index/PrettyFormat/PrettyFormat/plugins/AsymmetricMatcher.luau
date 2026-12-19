local Parent = script.Parent.Parent
local CollectionsModule = require(Parent.Collections)
local PrintListItemsFunction = CollectionsModule.printListItems
local PrintTableEntriesFunction = CollectionsModule.printTableEntries
local _ = require(Parent.Types)
local JestAsymmetricMatcher = require(Parent.Parent.Symbol).for_("jest.asymmetricMatcher")

local function _(Text: string): string
	return Text:gsub("%%([%$%%%^%*%(%)%.%[%]%+%-%?])", "%1")
end

return {
	serialize = function(p1, p2, p3, Count: number, p4, Callback)
		-- upvalues: PrintListItemsFunction (copy), PrintTableEntriesFunction (copy)
		local String = p1:toString()
		
		if String == "ArrayContaining" or String == "ArrayNotContaining" then
			Count += 1
			
			return if p2.maxDepth < Count then "[" .. String .. "]" else String .. " " .. "{" .. PrintListItemsFunction(p1.sample, p2, p3, Count, p4, Callback) .. "}"
		end
		if String == "ObjectContaining" or String == "ObjectNotContaining" then
			Count += 1
			
			return if p2.maxDepth < Count then "[" .. String .. "]" else String .. " " .. "{" .. PrintTableEntriesFunction(p1.sample, p2, p3, Count, p4, Callback) .. "}"
		end
		if String == "StringMatching" or String == "StringNotMatching" then
			return String .. " " .. Callback(p1.sample, p2, p3, Count, p4)
		end
		if String == "StringContaining" or String == "StringNotContaining" then
			return String .. " " .. Callback(p1.sample:gsub("%%([%$%%%^%*%(%)%.%[%]%+%-%?])", "%1"), p2, p3, Count, p4)
		end
		if typeof(p1.toAsymmetricMatcher) ~= "function" then
			error("Asymmetric matcher does not implement toAsymmetricMatcher()")
		end
		return p1:toAsymmetricMatcher()
	end,
	test = function(p1): boolean
		-- upvalues: JestAsymmetricMatcher (copy)
		return typeof(p1) == "table" and (p1 ~= nil and p1["$$typeof"] == JestAsymmetricMatcher)
	end
}