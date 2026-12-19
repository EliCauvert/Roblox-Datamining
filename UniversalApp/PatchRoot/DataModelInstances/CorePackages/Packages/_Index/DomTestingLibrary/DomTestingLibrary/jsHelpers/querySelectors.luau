local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array
local GetNodeTestIdFunction = require(script.Parent.Parent["get-node-test-id"]).getNodeTestId

local function getDescendantsMatching(Object, p1, p2, Count)
	-- upvalues: Array (copy), GetNodeTestIdFunction (copy)
	local List = {}
	
	for _, descendant in Object:GetDescendants() do
		if Array.some(p1, function(AttributeName): boolean
			-- upvalues: p2 (copy), descendant (copy), GetNodeTestIdFunction (upval)
			if not p2 then
				return descendant.ClassName:find(AttributeName) ~= nil
			elseif p2 == "property" then
				local _, Result = pcall(function()
					-- upvalues: descendant (upval), AttributeName (copy)
					return descendant[AttributeName]
				end)
				
				return Result ~= nil
			else
				return if p2 == "tag" then GetNodeTestIdFunction(descendant) ~= nil else descendant:GetAttribute(AttributeName) ~= nil
			end
		end) then
			if Count == 1 then
				return descendant
			end
			table.insert(List, descendant)
			
			if Count == #List then
				return List
			end
		end
	end
	return List
end

return {
	querySelector = function(p3, p4, p5)
		-- upvalues: getDescendantsMatching (copy)
		return (getDescendantsMatching(p3, p4, p5, 1))
	end,
	querySelectorAll = function(p3, p4, p5)
		-- upvalues: getDescendantsMatching (copy)
		return (getDescendantsMatching(p3, p4, p5))
	end,
	matches = function(p3, p4, p5)
		-- upvalues: Array (copy), GetNodeTestIdFunction (copy)
		return Array.some(p4, function(AttributeName): boolean
			-- upvalues: p5 (copy), p3 (copy), GetNodeTestIdFunction (upval)
			if not p5 then
				return p3.ClassName:find(AttributeName) ~= nil
			elseif p5 == "property" then
				local _, Result = pcall(function()
					-- upvalues: p3 (upval), AttributeName (copy)
					return p3[AttributeName]
				end)
				
				return Result ~= nil
			else
				return if p5 == "tag" then GetNodeTestIdFunction(p3) ~= nil else p3:GetAttribute(AttributeName) ~= nil
			end
		end)
	end
}