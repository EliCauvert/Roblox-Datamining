local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceChatPerfOptModule = require(BuildExperience.Flags.FFlagBuildExperienceChatPerfOpt)
local FFlagBuildExperienceOptimisticAnsweredQuestionStepModule = require(BuildExperience.Flags.FFlagBuildExperienceOptimisticAnsweredQuestionStep)
local UseStepRowsFunction = require(script.Parent.useStepRows).useStepRows

local function _(p1): boolean
	-- upvalues: FFlagBuildExperienceOptimisticAnsweredQuestionStepModule (copy)
	return p1.body ~= nil or (if FFlagBuildExperienceOptimisticAnsweredQuestionStepModule and p1.isRunning ~= true then p1.answers ~= nil and #p1.answers > 0 else false)
end

return function(p1)
	-- upvalues: UseStepRowsFunction (copy), ReactModule (copy), FFlagBuildExperienceOptimisticAnsweredQuestionStepModule (copy), FFlagBuildExperienceChatPerfOptModule (copy)
	local UseStepRowsResult = UseStepRowsFunction(p1.segment)
	local CountUseStepRowsResult = #UseStepRowsResult
	local OnRowCountFunction = p1.onRowCount
	local Key = p1.segment.key
	local OpenRows = p1.openRows
	local OnToggleRowFunction = p1.onToggleRow
	local AutoOpenRowId = p1.autoOpenRowId
	local LoadingRowId = p1.loadingRowId
	local OnNewestSummaryFunction = p1.onNewestSummary
	ReactModule.useLayoutEffect(function()
		-- upvalues: OnRowCountFunction (copy), Key (copy), CountUseStepRowsResult (copy)
		if OnRowCountFunction ~= nil then
			OnRowCountFunction(Key, CountUseStepRowsResult)
		end
		return nil
	end, { OnRowCountFunction, Key, CountUseStepRowsResult })
	local Key1 = nil
	
	for i = CountUseStepRowsResult, 1, -1 do
		local UseStepRowsResultEntry = UseStepRowsResult[i]
		
		if UseStepRowsResultEntry.body == nil and not (if FFlagBuildExperienceOptimisticAnsweredQuestionStepModule and UseStepRowsResultEntry.isRunning ~= true and UseStepRowsResultEntry.answers ~= nil then #UseStepRowsResultEntry.answers > 0 else false) then
			continue
		end
		Key1 = UseStepRowsResult[i].key
		break
	end
	ReactModule.useLayoutEffect(function()
		-- upvalues: OnNewestSummaryFunction (copy), Key (copy), Key1 (ref)
		if OnNewestSummaryFunction ~= nil then
			OnNewestSummaryFunction(Key, Key1)
		end
		return nil
	end, { OnNewestSummaryFunction, Key, Key1 })
	local StartIndex = p1.startIndex or 0
	local Rows = {}
	
	for i1, value in UseStepRowsResult do
		local Text: string = `{Key}:{value.key}`
		local OpenRow = if OpenRows == nil then nil else OpenRows[Text]
		local IsTextMatch = if OpenRow == nil then Text == AutoOpenRowId else OpenRow
		table.insert(Rows, {
			key = value.key,
			rowId = if FFlagBuildExperienceChatPerfOptModule then Text else nil,
			index = StartIndex + i1,
			title = value.title,
			body = value.body,
			markdown = value.markdown,
			answers = value.answers,
			isRunning = value.isRunning == true or Text == LoadingRowId,
			isFailed = value.isFailed == true,
			isLast = p1.isLastList and i1 == CountUseStepRowsResult,
			isExpanded = IsTextMatch,
			onToggle = if FFlagBuildExperienceChatPerfOptModule then nil else function()
				-- upvalues: OnToggleRowFunction (copy), Text (copy), IsTextMatch (copy)
				if OnToggleRowFunction ~= nil then
					OnToggleRowFunction(Text, not IsTextMatch)
				end
			end,
			onToggleRow = if FFlagBuildExperienceChatPerfOptModule then OnToggleRowFunction else nil
		})
	end
	return { rows = Rows }
end