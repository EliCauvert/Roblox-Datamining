-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CryoModule = require(game:GetService("CorePackages").Packages.Cryo)
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local AddGameStatModule = require(Actions.AddGameStat)
local RemoveGameStatModule = require(Actions.RemoveGameStat)
local SetGameStatTextModule = require(Actions.SetGameStatText)
local SetGameStatAddIdModule = require(Actions.SetGameStatAddId)
local FFlagLeaderstatsWithASideOfClientModule = require(Parent.Flags.FFlagLeaderstatsWithASideOfClient)
local FormatStatStringModule = require(Parent.FormatStatString)

local function gameStatsComp(A, B)
	-- upvalues: FFlagLeaderstatsWithASideOfClientModule (copy)
	if A.isPrimary ~= B.isPrimary then
		return A.isPrimary
	end
	if A.priority ~= B.priority then
		return B.priority < A.priority
	end
	if FFlagLeaderstatsWithASideOfClientModule then
		local ServerAddId = A.serverAddId
		local ServerAddId1 = B.serverAddId
		
		if ServerAddId and ServerAddId1 then
			return ServerAddId < ServerAddId1
		end
	end
	return A.addId < B.addId
end

local Count = 0

return function(p1, p2)
	-- upvalues: AddGameStatModule (copy), FormatStatStringModule (copy), FFlagLeaderstatsWithASideOfClientModule (copy), Count (ref), CryoModule (copy), gameStatsComp (copy), RemoveGameStatModule (copy), SetGameStatTextModule (copy), SetGameStatAddIdModule (copy)
	local p3 = p1 or {}
	
	if p2.type == AddGameStatModule.name then
		local AddId = nil
		local ServerAddId = nil
		local FormatStatStringModuleResult = FormatStatStringModule(nil)
		local List = {}
		
		for _, Value in ipairs(p3) do
			if Value.name == p2.statName then
				AddId = Value.addId
				FormatStatStringModuleResult = Value.text
				
				if FFlagLeaderstatsWithASideOfClientModule then
					ServerAddId = Value.serverAddId
				end
			else
				table.insert(List, Value)
			end
		end
		Count += 1
		local JoinResult = CryoModule.List.join(List, {
			{
				name = p2.statName,
				text = FormatStatStringModuleResult,
				addId = AddId or Count,
				isPrimary = p2.isPrimary,
				priority = p2.priority,
				serverAddId = ServerAddId
			}
		})
		table.sort(JoinResult, gameStatsComp)
		
		return JoinResult
	elseif p2.type == RemoveGameStatModule.name then
		return CryoModule.List.filter(p3, function(p4): boolean
			-- upvalues: p2 (copy)
			return p4.name ~= p2.statName
		end)
	elseif p2.type == SetGameStatTextModule.name then
		return CryoModule.List.map(p3, function(p4)
			-- upvalues: p2 (copy), CryoModule (upval)
			return p4.name == p2.statName and CryoModule.Dictionary.join(p4, { text = p2.text }) or p4
		end)
	elseif FFlagLeaderstatsWithASideOfClientModule and p2.type == SetGameStatAddIdModule.name then
		local MapResult = CryoModule.List.map(p3, function(p4)
			-- upvalues: p2 (copy), CryoModule (upval)
			return p4.name == p2.statName and CryoModule.Dictionary.join(p4, { serverAddId = p2.serverAddId }) or p4
		end)
		table.sort(MapResult, gameStatsComp)
		
		return MapResult
	else
		return p3
	end
end