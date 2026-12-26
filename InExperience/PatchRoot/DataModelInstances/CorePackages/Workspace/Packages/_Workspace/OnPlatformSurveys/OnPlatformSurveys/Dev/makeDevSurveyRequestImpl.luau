-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local PromiseModule = require(OnPlatformSurveys.Parent.Promise)
local InlineQuestionTypeModule = require(OnPlatformSurveys.Enums.InlineQuestionType)
local _ = require(OnPlatformSurveys.Types.InlineSurveyTypes)
local List = {
	{
		questionId = "q1",
		title = "How would you rate your experience today?",
		required = true,
		type = InlineQuestionTypeModule.MultipleChoiceSingle,
		choices = {
			{ id = "great", label = "Great" },
			{ id = "ok", label = "Okay" },
			{ id = "bad", label = "Not great" }
		}
	}
}
local Questions = {
	{
		questionId = "rating",
		title = "How would you rate your experience today?",
		required = true,
		type = InlineQuestionTypeModule.MultipleChoiceSingle,
		choices = {
			{ id = "great", label = "Great", next = "details" },
			{ id = "ok", label = "Okay", next = "details" },
			{ id = "bad", label = "Not great", next = "issues" }
		}
	},
	{
		questionId = "issues",
		title = "What went wrong?",
		required = true,
		type = InlineQuestionTypeModule.MultipleChoiceMulti,
		choices = {
			{ id = "performance", label = "Performance" },
			{ id = "bugs", label = "Bugs" },
			{ id = "confusing", label = "Confusing to use" }
		}
	},
	{
		questionId = "details",
		title = "Anything else you'd like to share?",
		type = InlineQuestionTypeModule.Text
	}
}

local function isResponseUrl(Text: string): boolean --[[ Line: 77 | Recovered 1 call inlined by the compiler ]]
	return string.sub(Text, -16) == "/survey/response"
end

local function makeRequestImplFor(SurveyId, p1)
	-- upvalues: PromiseModule (copy), isResponseUrl (copy)
	return function(p2, _, _)
		-- upvalues: PromiseModule (upval), SurveyId (copy), p1 (copy), isResponseUrl (upval)
		return PromiseModule.new(function(Callback)
			-- upvalues: p2 (copy), SurveyId (upval), p1 (upval), isResponseUrl (upval)
			task.delay(0.4, function()
				-- upvalues: p2 (upval), Callback (copy), SurveyId (upval), p1 (upval), isResponseUrl (upval)
				if isResponseUrl(p2) then
					Callback({
						responseCode = 200,
						responseBody = { responseId = "dev-response" }
					})
				else
					Callback({
						responseCode = 200,
						responseBody = {
							shouldPromptSurvey = true,
							surveyId = SurveyId,
							questions = p1
						}
					})
				end
			end)
		end)
	end
end

return {
	SURVEY_ID = "dev-survey",
	BRANCHING_SURVEY_ID = "dev-branching-survey",
	RESPONSE_DELAY_SECONDS = 0.4,
	makeRequestImpl = function()
		-- upvalues: List (copy), PromiseModule (copy)
		local SurveyId = "dev-survey"
		
		return function(p1, _, _)
			-- upvalues: PromiseModule (upval), SurveyId (copy), List (copy)
			return PromiseModule.new(function(Callback)
				-- upvalues: p1 (copy), SurveyId (upval), List (upval), isResponseUrl (upval)
				task.delay(0.4, function()
					-- upvalues: p1 (upval), Callback (copy), SurveyId (upval), List (upval), isResponseUrl (upval)
					if isResponseUrl(p1) then
						Callback({
							responseCode = 200,
							responseBody = { responseId = "dev-response" }
						})
					else
						Callback({
							responseCode = 200,
							responseBody = {
								shouldPromptSurvey = true,
								surveyId = SurveyId,
								questions = List
							}
						})
					end
				end)
			end)
		end
	end,
	makeBranchingRequestImpl = function()
		-- upvalues: Questions (copy), PromiseModule (copy)
		local SurveyId = "dev-branching-survey"
		
		return function(p1, _, _)
			-- upvalues: PromiseModule (upval), SurveyId (copy), Questions (copy)
			return PromiseModule.new(function(Callback)
				-- upvalues: p1 (copy), SurveyId (upval), Questions (upval), isResponseUrl (upval)
				task.delay(0.4, function()
					-- upvalues: p1 (upval), Callback (copy), SurveyId (upval), Questions (upval), isResponseUrl (upval)
					if isResponseUrl(p1) then
						Callback({
							responseCode = 200,
							responseBody = { responseId = "dev-response" }
						})
					else
						Callback({
							responseCode = 200,
							responseBody = {
								shouldPromptSurvey = true,
								surveyId = SurveyId,
								questions = Questions
							}
						})
					end
				end)
			end)
		end
	end,
	QUESTIONS = List,
	BRANCHING_QUESTIONS = Questions
}