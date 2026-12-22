local function kindMatches(Text: string, p1)
	local Replaced = string.gsub(Text, "%s", "")
	local IsSegmentMatch = string.sub(Replaced, -1) == "?"
	
	if IsSegmentMatch then
		Replaced = string.sub(Replaced, 1, -2)
	end
	if p1 == nil then
		return IsSegmentMatch, IsSegmentMatch
	end
	for i in string.gmatch(Replaced, "[^|]+") do
		if typeof(p1) == i then
			return true, IsSegmentMatch
		end
	end
	return false, IsSegmentMatch
end

local self = setmetatable({}, { __mode = "k" })
local config = { inputCalls = 0, allowed = {} }

local function problemsOf(p2, EventName, p3, List)
	-- upvalues: kindMatches (copy)
	local List1 = {}
	
	for i, value in List do
		local Field = p2.fields[i]
		
		if Field == nil then
			if p2.open ~= true then
				table.insert(List1, `telemetry {EventName} ({p3}) sent field "{i}", which its declaration does not list`)
			end
		elseif not kindMatches(Field, value) then
			table.insert(List1, `telemetry {EventName} ({p3}) field "{i}" is a {typeof(value)}, declared {Field}`)
		end
	end
	for i1, field in p2.fields do
		if List[i1] == nil and not select(2, kindMatches(field, nil)) then
			table.insert(List1, `telemetry {EventName} ({p3}) is missing the required field "{i1}" ({field})`)
		end
	end
	return List1
end

local function merge(p4, p5)
	local Fields = {}
	
	for i, field in p4.fields do
		local Field: string = p5.fields[i]
		
		if Field == nil then
			Fields[i] = if string.sub(field, -1) == "?" then field else field .. "?"
		elseif Field == field then
			Fields[i] = field
		else
			local IsSegmentMatch: boolean = string.sub(field, -1) == "?" or string.sub(Field, -1) == "?"
			local Text = string.gsub(field, "%?$", "") .. "|" .. string.gsub(Field, "%?$", "")
			Fields[i] = if IsSegmentMatch then Text .. "?" else Text
		end
	end
	for i1, field1 in p5.fields do
		if p4.fields[i1] == nil then
			Fields[i1] = if string.sub(field1, -1) == "?" then field1 else field1 .. "?"
		end
	end
	return {
		eventName = p4.eventName,
		trigger = if p4.trigger == nil or p4.trigger == p5.trigger then p5.trigger elseif p5.trigger == nil then p4.trigger else nil,
		open = p4.open == true or p5.open == true,
		fields = Fields
	}
end

local function discover(Object)
	-- upvalues: merge (copy)
	local t = {}
	
	for _, ModuleScript in Object:GetDescendants() do
		if ModuleScript:IsA("ModuleScript") and string.find(ModuleScript.Name, "TelemetryModules$") ~= nil then
			local Success, Result = pcall(require, ModuleScript)
			
			if Success and type(Result) == "table" then
				for _, value in Result do
					for _, event in value.events do
						local EventName = if event.anyName == nil then event.eventName else `*{event.anyName}:{event.eventName}`
						local Entry = t[EventName]
						t[EventName] = if Entry == nil then event else merge(Entry, event)
					end
				end
			end
		end
	end
	return t
end

local v1 = nil

return {
	declarations = function(p6)
		-- upvalues: v1 (ref), discover (copy)
		if v1 == nil then
			v1 = discover(p6)
		end
		return v1
	end,
	create = function(List1, Callback1, Enabled, Callback)
		-- upvalues: merge (copy), config (copy), problemsOf (copy), self (copy)
		local t = {}
		local t1 = {}
		
		if Callback ~= nil then
			for i, value in List1 do
				local NameFlag = value.nameFlag
				local CallbackResult = if NameFlag == nil then nil else Callback(NameFlag)
				
				if CallbackResult ~= nil and CallbackResult ~= i then
					t1[i] = true
					local Entry = t[CallbackResult]
					t[CallbackResult] = if Entry == nil then value else merge(Entry, value)
				end
			end
		end
		local Tbl = {}
		local Tbl1 = {}
		local InputCalls = config.inputCalls
		local Copy = table.clone(config.allowed)
		config.inputCalls = 0
		config.allowed = {}
		local t2 = {}
		
		for _, value1 in List1 do
			if value1.anyName ~= nil then
				local List = t2[value1.anyName] or {}
				table.insert(List, value1)
				t2[value1.anyName] = List
			end
		end
		local config1 = {
			allow = function(Key, p6)
				-- upvalues: Copy (copy)
				assert(p6 ~= "", "an allowed event cites its reason")
				Copy[Key] = p6
			end,
			markInput = function()
				-- upvalues: InputCalls (ref), Tbl1 (copy)
				InputCalls += 1
				table.clear(Tbl1)
			end,
			sent = function(p6, p7, p8)
				-- upvalues: Tbl (copy), Tbl1 (copy), InputCalls (ref), Copy (copy), t1 (copy), List1 (copy), t (copy), t2 (copy), problemsOf (upval), Callback1 (copy), Enabled (copy)
				local EventName = p7.eventName
				
				if EventName == "LuaAppPage_Entered" then
					table.clear(Tbl)
					table.clear(Tbl1)
					InputCalls = 0
				end
				if Copy[EventName] ~= nil then return end
				local T = if p8 == nil or p8.customFields == nil then {} else p8.customFields
				local Entry = if t1[EventName] then nil else List1[EventName]
				local Entry1 = t[EventName]
				
				if Entry1 ~= nil then
					if Entry == nil then
						Entry = Entry1
					elseif p6 ~= "LogEvent" then
						Entry = Entry1
					end
				end
				if Entry == nil then
					local Entry2 = t2[p6]
					
					if Entry2 == nil then return end
					local v2 = nil
					
					for _, value in Entry2 do
						local ProblemsOfResult = problemsOf(value, EventName, p6, T)
						
						if #ProblemsOfResult == 0 then return end
						if v2 == nil or #ProblemsOfResult < #v2 then
							v2 = ProblemsOfResult
						end
					end
					for _, value1 in v2 do
						Callback1(value1)
					end
					return
				else
					for _, value2 in problemsOf(Entry, EventName, p6, T) do
						Callback1(value2)
					end
					if Enabled == false then return end
					local Trigger = Entry.trigger
					
					if Trigger == "mount" then
						local Text: string = `{p6}:{EventName}`
						Tbl[Text] = (Tbl[Text] or 0) + 1
						
						if Tbl[Text] > 1 then
							Callback1(`telemetry {EventName} (mount, {p6}) was sent {Tbl[Text]} times in one page visit; a mount event is sent once`)
							
							return
						end
					elseif Trigger == "tap" or Trigger == "change" then
						if InputCalls == 0 then
							Callback1(`telemetry {EventName} ({Trigger}) was sent with no test input call in this page visit`)
						end
						local Text: string = `{p6}:{EventName}`
						Tbl1[Text] = (Tbl1[Text] or 0) + 1
						
						if Tbl1[Text] > 1 then
							Callback1(`telemetry {EventName} ({Trigger}, {p6}) was sent {Tbl1[Text]} times for one test input; it is sent at most once per input`)
						end
					end
				end
			end
		}
		self[config1] = true
		
		return config1
	end,
	discover = discover,
	markInput = function()
		-- upvalues: config (copy), self (copy)
		config.inputCalls += 1
		
		for i in self do
			i.markInput()
		end
	end,
	allow = function(p9, p10)
		-- upvalues: config (copy), self (copy)
		config.allowed[p9] = p10
		
		for i in self do
			i.allow(p9, p10)
		end
	end,
	endTest = function()
		-- upvalues: config (copy)
		config.inputCalls = 0
		config.allowed = {}
	end
}