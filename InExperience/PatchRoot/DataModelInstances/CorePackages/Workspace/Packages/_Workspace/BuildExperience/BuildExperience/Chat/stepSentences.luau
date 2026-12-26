-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.3ms ]]

local FFlagBuildExperienceTurnWorkTelemetryModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagBuildExperienceTurnWorkTelemetry)
local _ = require(script.Parent.chatTypes)
local ThoughtHeadingModule = require(script.Parent.thoughtHeading)

local function normalize(Text: string): string
	return (string.match(string.gsub(string.gsub(string.lower(Text), "[%p%c]", " "), "%s+", " "), "^%s*(.-)%s*$"))
end

local function readsAsSameStep(p1, p2): boolean
	-- upvalues: normalize (copy)
	if p1.localTool ~= nil or p2.localTool ~= nil then
		return false
	elseif (p1.isFailed == true) ~= (p2.isFailed == true) then
		return false
	elseif p1.isFallback or p2.isFallback then
		return p1.isFallback == p2.isFallback and p1.toolKey == p2.toolKey
	else
		local Title = p2.title
		local NormalizeResult = normalize(p1.title)
		
		return NormalizeResult ~= "" and NormalizeResult == normalize(Title)
	end
end

local function mergeRepeats(List)
	-- upvalues: readsAsSameStep (copy)
	local List1 = {}
	
	for _, Value in List do
		local Item = List1[#List1]
		
		if Item == nil or not readsAsSameStep(Item, Value) then
			table.insert(List1, table.clone(Value))
		else
			if Value.isFallback then
				Item.title = Value.title
			end
			Item.hasActiveCall = Item.hasActiveCall == true or Value.hasActiveCall == true
			
			if Value.body ~= nil then
				Item.body = if Item.body == nil then Value.body else `{Item.body}\n\n{Value.body}`
			end
		end
	end
	return List1
end

local function joinParagraphs(Body, Body1) --[[ Line: 96 | Recovered 5 calls inlined by the compiler ]]
	return if Body == nil or Body == "" then Body1 elseif Body1 == nil or Body1 == "" then Body else `{Body}\n\n{Body1}`
end

local function groupSteps(List, Callback, p1, p2)
	-- upvalues: ThoughtHeadingModule (copy), FFlagBuildExperienceTurnWorkTelemetryModule (copy), joinParagraphs (copy)
	local List1 = {}
	local Body = nil
	
	for i, Value in List do
		if Value.kind ~= "thought" then
			if Value.kind == "tool_call" then
				local LocalTool = if p2 == nil then nil else p2[Value.toolCallId]
				
				if Value.status == "failed" then
					table.insert(List1, {
						isFailed = true,
						key = `Step{i}`,
						title = Callback(Value),
						titleSource = if FFlagBuildExperienceTurnWorkTelemetryModule then "failed" else nil,
						localTool = LocalTool
					})
				else
					local DisplaySummary = Value.displaySummary
					local Item = List1[#List1]
					
					if LocalTool ~= nil then
						local Data = {
							key = `Step{i}`,
							title = DisplaySummary or Callback(Value),
							titleSource = if FFlagBuildExperienceTurnWorkTelemetryModule then "askedUser" else nil
						}
						Data.body = Body
						Data.hasActiveCall = LocalTool.isWaiting
						Data.localTool = LocalTool
						table.insert(List1, Data)
						Body = nil
					elseif DisplaySummary == nil and Item ~= nil and not Item.isFailed and not Item.isFallback and Item.localTool == nil then
						local Body3 = Item.body
						Item.body = joinParagraphs(Body3, Body)
						Item.hasActiveCall = Item.hasActiveCall == true or Value.kind == "tool_call" and (Value.status == "pending" or (Value.status == "in_progress" or Value.status == nil))
						Body = nil
					else
						local Data = {
							key = `Step{i}`,
							title = DisplaySummary or Callback(Value),
							titleSource = if FFlagBuildExperienceTurnWorkTelemetryModule then if DisplaySummary == nil then "fallback" else "summary" else nil
						}
						Data.body = Body
						Data.isFallback = DisplaySummary == nil
						Data.toolKey = if DisplaySummary == nil then Value.title or "" else nil
						Data.hasActiveCall = Value.kind == "tool_call" and (Value.status == "pending" or (Value.status == "in_progress" or Value.status == nil))
						table.insert(List1, Data)
						Body = nil
					end
					continue
				end
				continue
			end
			continue
		end
		local SplitThoughtResult = ThoughtHeadingModule.splitThought(Value.text)
		local Title = SplitThoughtResult.title
		
		if Title ~= nil then
			local Body1 = if SplitThoughtResult.body == "" then nil else SplitThoughtResult.body
			table.insert(List1, {
				key = `Step{i}`,
				title = Title,
				titleSource = if FFlagBuildExperienceTurnWorkTelemetryModule then "heading" else nil,
				body = joinParagraphs(Body, Body1)
			})
			Body = nil
		elseif SplitThoughtResult.body ~= "" then
			local Body2 = SplitThoughtResult.body
			Body = joinParagraphs(Body, Body2)
		end
	end
	local v1 = nil
	
	for i = #List1, 1, -1 do
		if List1[i].localTool ~= nil then
			continue
		end
		v1 = List1[i]
		break
	end
	if not p1 and Body ~= nil and v1 ~= nil and not v1.isFailed then
		local Body4 = v1.body
		v1.body = joinParagraphs(Body4, Body)
	end
	return List1
end

local function buildStepRows(p3, p4, p5, Enabled, p6, Callback)
	-- upvalues: mergeRepeats (copy), groupSteps (copy), FFlagBuildExperienceTurnWorkTelemetryModule (copy), joinParagraphs (copy)
	local List = {}
	
	for _, Value in mergeRepeats((groupSteps(p3, p4, p5 and Enabled ~= true, p6))) do
		local IsHasActiveCall: boolean = p5 and (not Value.isFailed and Value.hasActiveCall == true)
		local LocalTool = Value.localTool
		local CallbackResult = if LocalTool == nil or Callback == nil then nil else Callback(LocalTool)
		local Body = Value.body
		local Text = if CallbackResult == nil then nil else CallbackResult.text
		table.insert(List, {
			key = Value.key,
			title = Value.title,
			titleSource = Value.titleSource,
			toolKey = if FFlagBuildExperienceTurnWorkTelemetryModule then Value.toolKey else nil,
			body = joinParagraphs(Body, Text),
			markdown = if CallbackResult == nil then nil else CallbackResult.markdown,
			answers = if LocalTool == nil then nil else LocalTool.answers,
			isFailed = Value.isFailed,
			isRunning = if IsHasActiveCall then true else nil
		})
	end
	return List
end

return {
	sameTitle = function(p7, p8): boolean
		-- upvalues: normalize (copy)
		local NormalizeResult = normalize(p7)
		
		return NormalizeResult ~= "" and NormalizeResult == normalize(p8)
	end,
	buildStepRows = buildStepRows,
	hasSteps = function(p7): boolean
		-- upvalues: buildStepRows (copy)
		return #buildStepRows(p7, function(): string
			return ""
		end, false) > 0
	end,
	isActiveCall = function(p7): boolean
		return p7.kind == "tool_call" and (p7.status == "pending" or (p7.status == "in_progress" or p7.status == nil))
	end
}