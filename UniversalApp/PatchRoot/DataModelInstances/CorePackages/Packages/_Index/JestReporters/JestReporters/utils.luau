local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local String = LuauPolyfillModule.String
local Path = require(Parent1.Path).path
local ChalkLuaModule = require(Parent1.ChalkLua)

local function v8(Text: string): string
	return Text:gsub("\\", "/")
end

local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local JestUtilModule = require(Parent1.JestUtil)
local FormatTimeFunction = JestUtilModule.formatTime
local PluralizeFunction = JestUtilModule.pluralize
local _ = require(Parent.types)
local Callback = nil
local Callback1 = nil

local function trimAndFormatPath(p1, p2, p3, p4)
	-- upvalues: Callback (ref), Path (copy), v8 (copy), ChalkLuaModule (copy), String (copy)
	local v1 = p4 - p1
	local CallbackResult = Callback(p2, p3)
	local Basename = CallbackResult.basename
	local Dirname = CallbackResult.dirname
	local Length = utf8.len(Dirname .. Path.sep .. Basename)
	assert(Length ~= nil)
	
	if Length <= v1 then
		return v8(ChalkLuaModule.dim(Dirname .. Path.sep) .. ChalkLuaModule.bold(Basename))
	else
		local Length1 = utf8.len(Basename)
		assert(Length1)
		
		return if Length1 + 4 < v1 then v8(ChalkLuaModule.dim(("..." .. String.slice(Dirname, utf8.len(Dirname) - (v1 - 4 - Length1) + 1, utf8.len(Dirname) + 1)) .. Path.sep) .. ChalkLuaModule.bold(Basename)) elseif Length1 + 4 == v1 then v8(ChalkLuaModule.dim("..." .. Path.sep) .. ChalkLuaModule.bold(Basename)) else v8(ChalkLuaModule.bold("..." .. String.slice(Basename, Length1 - v1 - 4, Length1 + 1)))
	end
end

local function formatTestPath(p1, p2)
	-- upvalues: Callback (ref), v8 (copy), ChalkLuaModule (copy), Path (copy)
	local CallbackResult = Callback(p1, p2)
	
	return v8(ChalkLuaModule.dim(CallbackResult.dirname .. Path.sep) .. ChalkLuaModule.bold(CallbackResult.basename))
end

Callback = function(_, p1)
	-- upvalues: Path (copy)
	return { basename = Path:basename(p1), dirname = Path:dirname(p1) }
end

local function getValuesCurrentTestCases(CurrentTestCases)
	-- upvalues: Array (copy)
	if CurrentTestCases == nil then
		CurrentTestCases = {}
	end
	local NumFailingTests = 0
	local NumPassingTests = 0
	local NumPendingTests = 0
	local NumTodoTests = 0
	local NumTotalTests = 0
	Array.forEach(CurrentTestCases, function(p1)
		-- upvalues: NumFailingTests (ref), NumPassingTests (ref), NumPendingTests (ref), NumTodoTests (ref), NumTotalTests (ref)
		local Status = p1.testCaseResult.status
		
		if Status == "failed" then
			NumFailingTests += 1
		elseif Status == "passed" then
			NumPassingTests += 1
		elseif Status == "skipped" then
			NumPendingTests += 1
		elseif Status == "todo" then
			NumTodoTests += 1
		end
		NumTotalTests += 1
	end)
	
	return {
		numFailingTests = NumFailingTests,
		numPassingTests = NumPassingTests,
		numPendingTests = NumPendingTests,
		numTodoTests = NumTodoTests,
		numTotalTests = NumTotalTests
	}
end

local function getSummary(p1, p2)
	-- upvalues: getValuesCurrentTestCases (copy), ChalkLuaModule (copy), Boolean (copy), PluralizeFunction (copy), Callback1 (ref), Array (copy)
	local UnixTimestampMillisRatio = (DateTime.now().UnixTimestampMillis - p1.startTime) / 1000
	
	if p2 ~= nil and p2.roundTime then
		UnixTimestampMillisRatio = math.floor(UnixTimestampMillisRatio)
	end
	local ValuesCurrentTestCases = getValuesCurrentTestCases(if p2 == nil then nil else p2.currentTestCases)
	local Snapshot = p1.snapshot
	local Added = Snapshot.added
	local Unmatched: number = Snapshot.unmatched
	local Unchecked = Snapshot.unchecked
	local FilesRemoved = Snapshot.filesRemoved
	local DidUpdate = Snapshot.didUpdate
	local Matched = Snapshot.matched
	local Total = Snapshot.total
	local Updated = Snapshot.updated
	local NumFailedTestSuites = p1.numFailedTestSuites or 0
	local NumPassedTestSuites = p1.numPassedTestSuites or 0
	local NumPendingTestSuites = p1.numPendingTestSuites or 0
	local NewNumFailedTestSuites = NumFailedTestSuites + NumPassedTestSuites
	local NumTotalTestSuites = p1.numTotalTestSuites or 0
	local Text = ChalkLuaModule.bold("Test Suites: ") .. (if NumFailedTestSuites > 0 then ChalkLuaModule.bold(ChalkLuaModule.red(("%d failed"):format(NumFailedTestSuites))) .. ", " else "") .. (if NumPendingTestSuites > 0 then ChalkLuaModule.bold(ChalkLuaModule.yellow(("%d skipped"):format(NumPendingTestSuites))) .. ", " else "") .. (if NumPassedTestSuites > 0 then ChalkLuaModule.bold(ChalkLuaModule.green(("%d passed"):format(NumPassedTestSuites))) .. ", " else "") .. (if NewNumFailedTestSuites == NumTotalTestSuites then tostring(NumTotalTestSuites) else tostring(NewNumFailedTestSuites) .. " of " .. tostring(NumTotalTestSuites)) .. " total"
	local NewNumFailingTests = (p1.numFailedTests or 0) + ValuesCurrentTestCases.numFailingTests
	local NewNumPendingTests = (p1.numPendingTests or 0) + ValuesCurrentTestCases.numPendingTests
	local NewNumTodoTests = (p1.numTodoTests or 0) + ValuesCurrentTestCases.numTodoTests
	local NewNumPassingTests = (p1.numPassedTests or 0) + ValuesCurrentTestCases.numPassingTests
	
	return Array.join({
		Text,
		ChalkLuaModule.bold("Tests:       ") .. (if NewNumFailingTests > 0 then ChalkLuaModule.bold(ChalkLuaModule.red(("%d failed"):format(NewNumFailingTests))) .. ", " else "") .. (if NewNumPendingTests > 0 then ChalkLuaModule.bold(ChalkLuaModule.yellow(("%d skipped"):format(NewNumPendingTests))) .. ", " else "") .. (if NewNumTodoTests > 0 then ChalkLuaModule.bold(ChalkLuaModule.magenta(("%d todo"):format(NewNumTodoTests))) .. ", " else "") .. (if NewNumPassingTests > 0 then ChalkLuaModule.bold(ChalkLuaModule.green(("%d passed"):format(NewNumPassingTests))) .. ", " else "") .. ("%d total"):format((p1.numTotalTests or 0) + ValuesCurrentTestCases.numTotalTests),
		ChalkLuaModule.bold("Snapshots:   ") .. (if Unmatched > 0 then ChalkLuaModule.bold(ChalkLuaModule.red(("%d failed"):format(Unmatched))) .. ", " else "") .. (if Boolean.toJSBoolean(Unchecked) and not DidUpdate then ChalkLuaModule.bold(ChalkLuaModule.yellow(("%d obsolete"):format(Unchecked))) .. ", " else "") .. (if Boolean.toJSBoolean(Unchecked) and DidUpdate then ChalkLuaModule.bold(ChalkLuaModule.green(("%d removed"):format(Unchecked))) .. ", " else "") .. (if Boolean.toJSBoolean(FilesRemoved) and not DidUpdate then ChalkLuaModule.bold(ChalkLuaModule.yellow(PluralizeFunction("file", FilesRemoved) .. " obsolete")) .. ", " else "") .. (if Boolean.toJSBoolean(FilesRemoved) and DidUpdate then ChalkLuaModule.bold(ChalkLuaModule.green(PluralizeFunction("file", FilesRemoved) .. " removed")) .. ", " else "") .. (if Boolean.toJSBoolean(Updated) then ChalkLuaModule.bold(ChalkLuaModule.green(("%d updated"):format(Updated))) .. ", " else "") .. (if Boolean.toJSBoolean(Added) then ChalkLuaModule.bold(ChalkLuaModule.green(("%d written"):format(Added))) .. ", " else "") .. (if Boolean.toJSBoolean(Matched) then ChalkLuaModule.bold(ChalkLuaModule.green(("%d passed"):format(Matched))) .. ", " else "") .. ("%d total"):format(Total),
		(Callback1(UnixTimestampMillisRatio, if p2 == nil then 0 else p2.estimatedTime or 0, if p2 == nil then 0 else p2.width or 0))
	}, "\n")
end

Callback1 = function(UnixTimestampMillisRatio, EstimatedTime: number, Width: number): string
	-- upvalues: Boolean (copy), ChalkLuaModule (copy), FormatTimeFunction (copy)
	local Text = ChalkLuaModule.bold("Time:") .. ("        %s"):format(if Boolean.toJSBoolean(EstimatedTime) and EstimatedTime + 1 <= UnixTimestampMillisRatio then ChalkLuaModule.bold(ChalkLuaModule.yellow(FormatTimeFunction(UnixTimestampMillisRatio, 0))) else FormatTimeFunction(UnixTimestampMillisRatio, 0))
	
	if UnixTimestampMillisRatio < EstimatedTime then
		Text ..= (", estimated %s"):format(FormatTimeFunction(EstimatedTime, 0))
	end
	if Boolean.toJSBoolean(EstimatedTime > 2 and (UnixTimestampMillisRatio < EstimatedTime and Width)) then
		local Smallest = math.min(40, Width)
		local Smallest1 = math.min(math.floor(UnixTimestampMillisRatio / EstimatedTime * Smallest), Smallest)
		
		if Smallest >= 2 then
			Text ..= "\n" .. ChalkLuaModule.green("█"):rep(Smallest1) .. tostring(ChalkLuaModule.white("█"):rep(Smallest - Smallest1))
		end
	end
	return Text
end

return {
	printDisplayName = function(p1)
		-- upvalues: ChalkLuaModule (copy), Boolean (copy)
		local DisplayName = p1.displayName
		
		local function v18(...)
			-- upvalues: ChalkLuaModule (upval)
			return ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule.white(...)))
		end
		
		if not Boolean.toJSBoolean(DisplayName) then
			return ""
		end
		local Name = nil
		local Color = nil
		
		if DisplayName ~= nil then
			Name = DisplayName.name
			Color = DisplayName.color
		end
		local function v21(...)
			-- upvalues: Boolean (upval), Color (ref), ChalkLuaModule (upval), v18 (copy)
			return if Boolean.toJSBoolean(Color) and ChalkLuaModule[Color] ~= nil then ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule[Color](...))) else v18(...)
		end
		
		return if ChalkLuaModule.supportsColor == nil or ChalkLuaModule.supportsColor == true then v21((" %s "):format(Name)) else Name
	end,
	trimAndFormatPath = trimAndFormatPath,
	formatTestPath = formatTestPath,
	relativePath = Callback,
	getSummary = getSummary,
	wrapAnsiString = function(p1, _)
		return p1
	end
}