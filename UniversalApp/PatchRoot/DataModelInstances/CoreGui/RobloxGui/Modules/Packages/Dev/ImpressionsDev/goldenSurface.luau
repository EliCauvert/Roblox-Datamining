local _ = script:FindFirstAncestor("ImpressionsDev").Parent.Parent

local function normalized(Text: string)
	-- upvalues: normalized (copy)
	if type(Text) == "string" and string.match(Text, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
		return "<GenerateGUID>"
	end
	if type(Text) ~= "table" then
		return Text
	end
	local t = {}
	
	for i, value in Text do
		t[i] = normalized(value)
	end
	return t
end

local function _(p1): string
	local Name = if typeof(p1) == "EnumItem" then p1.Name else tostring(p1)
	
	return string.lower((string.sub(Name, 1, 1))) .. string.sub(Name, 2)
end

local function summarize(p1, Args)
	-- upvalues: normalized (copy)
	local StandardizedFields = {}
	local StandardizedFields1 = Args and Args.standardizedFields or {}
	for _, value in StandardizedFields1 do
		local Name = if typeof(value) == "EnumItem" then value.Name else tostring(value)
		table.insert(StandardizedFields, string.lower((string.sub(Name, 1, 1))) .. string.sub(Name, 2))
	end
	return {
		eventName = p1.eventName,
		eventContext = Args and Args.eventContext,
		standardizedFields = StandardizedFields,
		customFields = normalized(Args and Args.customFields or {})
	}
end

return table.freeze({
	recordedEvents = function(p2)
		-- upvalues: summarize (copy)
		local List = {}
		
		for _, value in p2.recorded.telemetry do
			if value.method == "LogEvent" then
				table.insert(List, (summarize(value.config, value.data)))
			end
		end
		return List
	end,
	goldenEvents = function(p3)
		-- upvalues: summarize (copy)
		local List = {}
		
		for _, call in p3.calls do
			if call.kind == "LogEvent" then
				local SummarizeResult = summarize(call.config, call.args)
				SummarizeResult.standardizedFields = table.clone(SummarizeResult.standardizedFields)
				
				for i = #SummarizeResult.standardizedFields, 1, -1 do
					if string.match(string.lower(SummarizeResult.standardizedFields[i]), "sessionid$") then
						table.remove(SummarizeResult.standardizedFields, i)
					end
				end
				if (SummarizeResult.eventName == "itemImpressions" or SummarizeResult.eventName == "itemImpressionsShadow") and SummarizeResult.customFields.interactionUuid == nil then
					SummarizeResult.customFields = table.clone(SummarizeResult.customFields)
					SummarizeResult.customFields.interactionUuid = "<GenerateGUID>"
				end
				table.insert(List, SummarizeResult)
			end
		end
		return List
	end,
	goldenEventIngest = function(p4)
		-- upvalues: normalized (copy)
		local List = {}
		
		for _, call in p4.calls do
			if call.kind == "eventIngest" then
				table.insert(List, {
					eventName = call.eventName,
					eventContext = call.eventContext,
					eventParameters = normalized(call.params)
				})
			end
		end
		return List
	end
})