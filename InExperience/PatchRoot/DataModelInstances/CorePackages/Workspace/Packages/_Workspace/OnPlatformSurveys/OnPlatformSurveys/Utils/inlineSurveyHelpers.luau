-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.0ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local SharedFlagsModule = require(OnPlatformSurveys.Parent.SharedFlags)
local FFlagInlineSurveyBranching = SharedFlagsModule.FFlagInlineSurveyBranching
local FFlagInlineSurveyChoiceTextEntry = SharedFlagsModule.FFlagInlineSurveyChoiceTextEntry
local InlineQuestionTypeModule = require(OnPlatformSurveys.Enums.InlineQuestionType)
local InlineSurveyTypesModule = require(OnPlatformSurveys.Types.InlineSurveyTypes)
local T = {}
local T1 = {}

local function trim(Text: string): string --[[ Line: 25 | Recovered 2 calls inlined by the compiler ]]
	return (Text:gsub("^%s*(.-)%s*$", "%1"))
end

local function buildChoiceTexts(p1)
	-- upvalues: T1 (copy), trim (copy)
	local ChoiceTexts = p1.choiceTexts
	
	if ChoiceTexts == nil then
		return nil
	end
	local T = {}
	local Flag = false
	
	for _, Value in p1.choiceIds or T1 do
		local TrimResult = trim(ChoiceTexts[Value] or "")
		
		if TrimResult ~= "" then
			T[Value] = TrimResult
			Flag = true
		end
	end
	return if Flag then T else nil
end

local function buildResponse(p2, p3)
	-- upvalues: InlineQuestionTypeModule (copy), FFlagInlineSurveyChoiceTextEntry (copy), buildChoiceTexts (copy), trim (copy)
	if p2.type == InlineQuestionTypeModule.Text then
		local TrimResult = trim(p3.text or "")
		
		return if TrimResult == "" then nil else { text = TrimResult }
	else
		local ChoiceIds = p3.choiceIds or {}
		
		return if #ChoiceIds == 0 then nil else {
			choiceIds = ChoiceIds,
			choiceTexts = if FFlagInlineSurveyChoiceTextEntry then buildChoiceTexts(p3) else nil
		}
	end
end

local function canSubmitAll(List, p2): boolean
	-- upvalues: T (copy), InlineQuestionTypeModule (copy)
	for _, Value in List do
		if Value.required == true then
			local v1 = p2[Value.questionId] or T
			
			if Value.type ~= InlineQuestionTypeModule.Text and not (if Value.type == InlineQuestionTypeModule.MultipleChoiceSingle then v1.choiceIds ~= nil and #v1.choiceIds == 1 else Value.type == InlineQuestionTypeModule.MultipleChoiceMulti and v1.choiceIds ~= nil and #v1.choiceIds >= 1) then
				return false
			end
		end
	end
	return true
end

local function indexOfQuestion(List, QuestionId)
	for i, Value in List do
		if Value.questionId == QuestionId then
			return i
		end
	end
	return nil
end

local function resolveNextQuestionId(p3, p4)
	local ChoiceIds = p4.choiceIds
	
	if p3.choices ~= nil and ChoiceIds ~= nil and #ChoiceIds > 0 then
		local ChoiceId = ChoiceIds[1]
		
		for _, Choice in p3.choices do
			if Choice.id == ChoiceId then
				return Choice.next or p3.next
			end
		end
	end
	return p3.next
end

local function getVisitedQuestions(List, p5)
	-- upvalues: T (copy), resolveNextQuestionId (copy), InlineSurveyTypesModule (copy)
	local List1 = {}
	local T1 = {}
	local v2 = if #List > 0 then 1 else nil
	local v3 = nil
	while v2 ~= nil and not T1[v2] do
		T1[v2] = true
		local Item = List[v2]
		table.insert(List1, Item)
		local A: number = v2
		local v4 = p5[Item.questionId] or T
		local Item1 = List[A]
		
		if Item1 == nil then
			v2 = nil
		else
			local ResolveNextQuestionIdResult = resolveNextQuestionId(Item1, v4)
			
			if ResolveNextQuestionIdResult ~= nil then
				if ResolveNextQuestionIdResult == InlineSurveyTypesModule.NEXT_END then
					v2 = nil
					continue
				else
					v3 = nil
					
					for i, Value in List do
						if Value.questionId == ResolveNextQuestionIdResult then
							v3 = i
							break
						end
					end
					if v3 ~= nil then
						v2 = v3
						continue
					end
				end
			end
			local B = A + 1
			v2 = if B <= #List then B else nil
		end
	end
	return List1
end

return {
	isAnswerComplete = function(p6, p7): boolean
		-- upvalues: InlineQuestionTypeModule (copy)
		return p6.type == InlineQuestionTypeModule.Text or (if p6.type == InlineQuestionTypeModule.MultipleChoiceSingle then p7.choiceIds ~= nil and #p7.choiceIds == 1 else p6.type == InlineQuestionTypeModule.MultipleChoiceMulti and (p7.choiceIds ~= nil and #p7.choiceIds >= 1))
	end,
	buildSubmitPayload = function(SurveyId, List, p6, IdempotencyKey, p7)
		-- upvalues: T (copy), buildResponse (copy)
		local Answers = {}
		
		for _, Value in List do
			local Response = buildResponse(Value, p6[Value.questionId] or T)
			
			if Response ~= nil then
				table.insert(Answers, {
					questionId = Value.questionId,
					type = Value.type,
					response = Response
				})
			end
		end
		return {
			surveyId = SurveyId,
			idempotencyKey = IdempotencyKey,
			answers = Answers,
			finished = if p7 == nil then nil else p7.finished
		}
	end,
	canSubmitAll = canSubmitAll,
	canAdvance = function(List, p8: number, Tbl, p9)
		-- upvalues: FFlagInlineSurveyBranching (copy), resolveNextQuestionId (copy), InlineSurveyTypesModule (copy), getVisitedQuestions (copy), canSubmitAll (copy), InlineQuestionTypeModule (copy)
		local Item = List[p8]
		
		if Item == nil then
			return false
		end
		local Enabled = nil
		if FFlagInlineSurveyBranching then
			local Item1 = List[p8]
			local v5 = nil
			
			if Item1 == nil then
				v5 = nil
			else
				local ResolveNextQuestionIdResult = resolveNextQuestionId(Item1, p9)
				local Flag = false
				
				if ResolveNextQuestionIdResult == nil then
					Flag = true
				elseif ResolveNextQuestionIdResult == InlineSurveyTypesModule.NEXT_END then
					v5 = nil
				else
					local v6 = nil
					
					for i, Value in List do
						if Value.questionId == ResolveNextQuestionIdResult then
							v6 = i
							break
						end
					end
					if v6 == nil then
						Flag = true
					else
						v5 = v6
					end
				end
				if Flag then
					local A = p8 + 1
					v5 = if A <= #List then A else nil
				end
			end
			Enabled = v5 == nil
		else
			Enabled = #List <= p8
		end
		if Enabled then
			local Copy = table.clone(Tbl)
			
			if Item ~= nil then
				Copy[Item.questionId] = p9
			end
			return (canSubmitAll(if FFlagInlineSurveyBranching then getVisitedQuestions(List, Copy) else List, Copy))
		else
			local Flag1 = true
			
			if Item.required == true then
				if Item.type == InlineQuestionTypeModule.Text then
					return true
				end
				if Item.type == InlineQuestionTypeModule.MultipleChoiceSingle then
					Flag1 = false
					
					if p9.choiceIds ~= nil then
						return #p9.choiceIds == 1
					end
				elseif Item.type == InlineQuestionTypeModule.MultipleChoiceMulti then
					Flag1 = false
					
					if p9.choiceIds ~= nil then
						return #p9.choiceIds >= 1
					end
				else
					Flag1 = false
				end
			end
			return Flag1
		end
	end,
	resolveNextIndex = function(List, p10: number, p11)
		-- upvalues: resolveNextQuestionId (copy), InlineSurveyTypesModule (copy)
		local Item = List[p10]
		
		if Item == nil then
			return nil
		end
		local ResolveNextQuestionIdResult = resolveNextQuestionId(Item, p11)
		
		if ResolveNextQuestionIdResult ~= nil then
			if ResolveNextQuestionIdResult == InlineSurveyTypesModule.NEXT_END then
				return nil
			end
			local v7 = nil
			
			for i, Value in List do
				if Value.questionId == ResolveNextQuestionIdResult then
					v7 = i
					break
				end
			end
			if v7 ~= nil then
				return v7
			end
		end
		local A = p10 + 1
		
		return if A <= #List then A else nil
	end,
	getVisitedQuestions = getVisitedQuestions,
	isLastQuestion = function(List, p12: number, p13): boolean
		-- upvalues: FFlagInlineSurveyBranching (copy), resolveNextQuestionId (copy), InlineSurveyTypesModule (copy)
		if not FFlagInlineSurveyBranching then
			return #List <= p12
		end
		local Item = List[p12]
		local v8 = nil
		
		if Item == nil then
			v8 = nil
		else
			local ResolveNextQuestionIdResult = resolveNextQuestionId(Item, p13)
			local Flag = false
			
			if ResolveNextQuestionIdResult == nil then
				Flag = true
			elseif ResolveNextQuestionIdResult == InlineSurveyTypesModule.NEXT_END then
				v8 = nil
			else
				local v9 = nil
				
				for i, Value in List do
					if Value.questionId == ResolveNextQuestionIdResult then
						v9 = i
						break
					end
				end
				if v9 == nil then
					Flag = true
				else
					v8 = v9
				end
			end
			if Flag then
				local A = p12 + 1
				v8 = if A <= #List then A else nil
			end
		end
		return v8 == nil
	end,
	mergeCurrentAnswerIntoBatch = function(Tbl, p14, p15)
		local Copy = table.clone(Tbl)
		
		if p14 ~= nil then
			Copy[p14.questionId] = p15
		end
		return Copy
	end,
	toggleChoice = function(p14, p15, p16)
		-- upvalues: T1 (copy)
		if not p16 then
			return { p15 }
		end
		local List = {}
		local Flag = false
		
		for _, Value in p14.choiceIds or T1 do
			if Value == p15 then
				Flag = true
			else
				table.insert(List, Value)
			end
		end
		if not Flag then
			table.insert(List, p15)
		end
		return List
	end
}