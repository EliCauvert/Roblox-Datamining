-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local HttpService = game:GetService("HttpService")
local MrRouterEnvName = game:DefineFastString("MrRouterEnvName", "")
local Module = {
	generateTraceparent = function(): string
		-- upvalues: HttpService (copy)
		return string.format("00-%s-%s-01", HttpService:GenerateGUID(false):gsub("-", ""):lower(), (HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 16):lower()))
	end,
	mergeMrRouterInTracestate = function(Text: string, MrRouterEnvName): string
		local Text1 = "mrrouter-env=" .. MrRouterEnvName
		local List = {}
		
		if Text and #Text > 0 then
			for i in Text:gmatch(" *([^,]+)") do
				table.insert(List, i)
			end
		end
		local function isMrRouterEntry(Text: string): boolean --[[ Line: 33 | Recovered 2 calls inlined by the compiler ]]
			return Text:sub(1, 13) == "mrrouter-env="
		end
		
		local v1 = nil
		
		for i1, Value in ipairs(List) do
			if if isMrRouterEntry(Value) then true else false then
				v1 = i1
				break
			end
		end
		if v1 == nil then
			table.insert(List, Text1)
			
			return table.concat(List, ",")
		end
		local List1 = {}
		
		for _, Value1 in ipairs(List) do
			if not (if isMrRouterEntry(Value1) then true else false) then
				table.insert(List1, Value1)
			end
		end
		table.insert(List1, v1, Text1)
		
		return table.concat(List1, ",")
	end
}

function Module.injectMrRouterHeaders(Tbl)
	-- upvalues: MrRouterEnvName (copy), Module (copy)
	if #MrRouterEnvName == 0 then
		return Tbl
	end
	local Copy = if Tbl then table.clone(Tbl) else {}
	
	if not Copy.Traceparent then
		Copy.Traceparent = Module.generateTraceparent()
	end
	Copy.Tracestate = Module.mergeMrRouterInTracestate(Copy.Tracestate, MrRouterEnvName)
	
	return Copy
end

Module["jest.config"] = script["jest.config"]

return Module