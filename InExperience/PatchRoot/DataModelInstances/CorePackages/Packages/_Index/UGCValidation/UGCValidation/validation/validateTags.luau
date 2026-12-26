-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent
local AnalyticsModule = require(Parent.Analytics)
local _ = require(Parent.util.Types)

return function(Object, p1)
	-- upvalues: CollectionService (copy), AnalyticsModule (copy)
	local Descendants = Object:GetDescendants()
	table.insert(Descendants, Object)
	local List = {}
	
	for _, Descendant in ipairs(Descendants) do
		if #CollectionService:GetTags(Descendant) > 0 then
			table.insert(List, Descendant)
		end
	end
	if #List > 0 then
		AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateTags, nil, p1)
		
		return false, {}
	else
		return true
	end
end