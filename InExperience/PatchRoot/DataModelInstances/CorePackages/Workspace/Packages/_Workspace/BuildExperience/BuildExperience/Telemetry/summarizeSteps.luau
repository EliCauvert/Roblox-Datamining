-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Chat.chatTypes)

local function createEmptyStats()
	return { count = 0, titleSources = {}, fallbackTools = {} }
end

local function addFallbackTool(List, Value) --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	if Value ~= "" and not table.find(List, Value) then
		table.insert(List, Value)
	end
end

return {
	summarizeSteps = function(List)
		-- upvalues: createEmptyStats (copy), addFallbackTool (copy)
		local EmptyStats = createEmptyStats()
		EmptyStats.count = #List
		
		for _, Value in List do
			local TitleSource = Value.titleSource
			EmptyStats.titleSources[TitleSource] = (EmptyStats.titleSources[TitleSource] or 0) + 1
			
			if Value.titleSource == "fallback" and Value.toolKey ~= nil then
				local FallbackTools = EmptyStats.fallbackTools
				local ToolKey = Value.toolKey
				addFallbackTool(FallbackTools, ToolKey)
			end
		end
		return EmptyStats
	end,
	combineStats = function(List)
		-- upvalues: createEmptyStats (copy)
		local EmptyStats = createEmptyStats()
		
		for _, EmptyStats1 in List do
			EmptyStats.count += EmptyStats1.count
			
			for i, TitleSource in EmptyStats1.titleSources do
				EmptyStats.titleSources[i] = (EmptyStats.titleSources[i] or 0) + TitleSource
			end
			for _, FallbackTool in EmptyStats1.fallbackTools do
				local FallbackTools = EmptyStats.fallbackTools
				
				if FallbackTool ~= "" and not table.find(FallbackTools, FallbackTool) then
					table.insert(FallbackTools, FallbackTool)
				end
			end
		end
		return EmptyStats
	end,
	joinFallbackTools = function(Tbl): string
		local Copy = table.clone(Tbl)
		table.sort(Copy)
		local Str = ""
		
		for _, Value in Copy do
			local Text = if Str == "" then Value else `{Str},{Value}`
			
			if #Text > 200 then break end
			Str = Text
		end
		return Str
	end
}