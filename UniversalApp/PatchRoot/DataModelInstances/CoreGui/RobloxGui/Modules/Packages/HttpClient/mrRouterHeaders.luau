local HostFlagsModule = require(script:FindFirstAncestor("HttpClient").Parent.PlatformFlags.hostFlags)

local function generateTraceparent(): string
	local HttpService = game:GetService("HttpService")
	
	return string.format("00-%s-%s-01", string.lower((string.gsub(HttpService:GenerateGUID(false), "-", ""))), (string.lower((string.sub(string.gsub(HttpService:GenerateGUID(false), "-", ""), 1, 16)))))
end

local function _(Text: string): boolean
	return string.sub(Text, 1, 13) == "mrrouter-env="
end

local function mergeMrRouterInTracestate(Text: string, FStringMrRouterEnvName): string
	local Text1 = "mrrouter-env=" .. FStringMrRouterEnvName
	local List = {}
	
	if Text and #Text > 0 then
		for i in string.gmatch(Text, " *([^,]+)") do
			table.insert(List, i)
		end
	end
	local v1 = nil
	
	for i1, value in List do
		if string.sub(value, 1, 13) == "mrrouter-env=" then
			v1 = i1
			break
		end
	end
	if v1 == nil then
		table.insert(List, Text1)
		
		return table.concat(List, ",")
	end
	local List1 = {}
	
	for _, value1 in List do
		if string.sub(value1, 1, 13) ~= "mrrouter-env=" then
			table.insert(List1, value1)
		end
	end
	table.insert(List1, v1, Text1)
	
	return table.concat(List1, ",")
end

return table.freeze({
	injectMrRouterHeaders = function(Tbl)
		-- upvalues: HostFlagsModule (copy), generateTraceparent (copy), mergeMrRouterInTracestate (copy)
		local FStringMrRouterEnvName = HostFlagsModule().FStringMrRouterEnvName
		
		if #FStringMrRouterEnvName == 0 then
			return Tbl
		end
		local Copy = if Tbl then table.clone(Tbl) else {}
		
		if not Copy.Traceparent then
			Copy.Traceparent = generateTraceparent()
		end
		Copy.Tracestate = mergeMrRouterInTracestate(Copy.Tracestate, FStringMrRouterEnvName)
		
		return Copy
	end
})