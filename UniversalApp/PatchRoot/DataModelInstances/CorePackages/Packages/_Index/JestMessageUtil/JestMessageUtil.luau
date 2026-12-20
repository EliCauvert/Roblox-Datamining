local Parent = script.Parent
local RegExpModule = require(Parent.RegExp)
local ChalkLuaModule = require(Parent.ChalkLua)
local Error1 = require(Parent.JestTypes).Error
local FormatFunction = require(Parent.PrettyFormat).format
local RobloxSharedModule = require(Parent.RobloxShared)
local NormalizePromiseErrorFunction = RobloxSharedModule.normalizePromiseError
local CleanLoadStringStackFunction = RobloxSharedModule.cleanLoadStringStack
local Callback1 = nil
local getStackTraceLines = nil
local Callback = nil
local v1 = ChalkLuaModule.bold("● ")
local DimFunction = ChalkLuaModule.dim

local function _(p1)
	return ((p1 or ""):match("^%s*(.-)%s*$"))
end

local _ = function(p1: string)
	return if p1:find("%s*at.*%(?:%d*:%d*%)?") or p1:find("%s*at.*%(?native%)?") then (p1 or ""):match("^%s*(.-)%s*$") else p1
end

local config = {
	test = function(_, Text: string): boolean
		return string.match(Text, "%S") == nil
	end
}

local _ = function(p1)
	return p1
end

local function formatExecError(Stack, p1, p2, p3, p4): string
	-- upvalues: Error1 (copy), NormalizePromiseErrorFunction (copy), FormatFunction (copy), Callback (ref), Callback1 (ref), config (copy), v1 (copy)
	if Stack == nil or Stack == "" or typeof(Stack) == "number" then
		Stack = Error1.new(("Expected an Error, but \"%s\" was thrown"):format((tostring(Stack))))
		Stack.stack = ""
	end
	local Text = nil
	local Stack1 = nil
	if typeof(Stack) == "string" or Stack == nil then
		if Stack == nil or Stack == "" then
			Stack = "EMPTY ERROR"
		end
		Text = ""
		Stack1 = Stack
	else
		if Stack.kind == "ExecutionError" then
			Stack = NormalizePromiseErrorFunction(Stack)
		end
		Text = Stack.message
		Stack1 = if typeof(Stack.stack) == "string" then Stack.stack else ("thrown: %s"):format(FormatFunction(Stack, { maxDepth = 3 }))
	end
	local CallbackResult = Callback(if Stack1 == "" then "" else Stack1)
	local Stack2 = CallbackResult.stack
	
	if string.find(CallbackResult.message, (Text or ""):match("^%s*(.-)%s*$"), 1, true) ~= nil then
		Text = CallbackResult.message
	end
	local Parts = string.split(Text, "\n")
	
	for i, part in Parts do
		Parts[i] = "    " .. part
	end
	local Joined = table.concat(Parts, "\n")
	local Text1: string = if Stack2 == "" or p2.noStackTrace then "" else "\n" .. Callback1(Stack2, p1, p2, p3)
	
	if typeof(Text1) ~= "string" or config:test(Joined) and config:test(Text1) then
		Joined = ("thrown: %s"):format((tostring(FormatFunction(Stack, { maxDepth = 3 }))))
	end
	return "  " .. v1 .. (if p4 then (" %s"):format(((Joined or ""):match("^%s*(.-)%s*$"))) else ("%s\n\n%s"):format("Test suite failed to run", Joined)) .. Text1 .. "\n"
end

local function removeInternalStackEntries(Parts, p5)
	local Count = 0
	local List = {}
	
	for _, part in Parts do
		local Flag = true
		
		if part:find("^%s+at <anonymous>.*$") then
			Flag = false
		elseif part:find("^%s+at Promise %(<anonymous>%).*$") or part:find("^%s+at new Promise %(<anonymous>%).*$") then
			Flag = false
		elseif part:find("^%s+at Generator.next %(<anonymous>%).*$") then
			Flag = false
		elseif part:find("^%s+at next %(native%).*$") then
			Flag = false
		elseif part:find("%s*at.*%(?:%d*:%d*%)?") and part:find("%s*at.*%(?native%)?") then
			if part:find("%s+at(.jasmine%-)") or part:find("%s+at(%s+jasmine%.buildExpectationResult)") then
				Flag = false
			else
				Count += 1
				
				if Count ~= 1 and p5.noStackTrace then
					Flag = false
				end
			end
		end
		if Flag then
			table.insert(List, part)
		end
	end
	return List
end

local _ = function(_, _, p6)
	-- upvalues: CleanLoadStringStackFunction (copy)
	return CleanLoadStringStackFunction(p6)
end

getStackTraceLines = function(Text: string, p6)
	-- upvalues: removeInternalStackEntries (copy)
	if p6 == nil then
		p6 = { noCodeFrame = false, noStackTrace = false }
	end
	local RemoveInternalStackEntriesResult = removeInternalStackEntries(string.split(Text, "\n"), p6)
	
	if p6.stackDepth and p6.stackDepth > 0 and p6.stackDepth < #RemoveInternalStackEntriesResult then
		local MoveResult = table.move(RemoveInternalStackEntriesResult, 1, p6.stackDepth, 1, {})
		table.insert(MoveResult, ("      ... %d more lines truncated"):format(#RemoveInternalStackEntriesResult - p6.stackDepth))
		
		return MoveResult
	else
		return RemoveInternalStackEntriesResult
	end
end

Callback1 = function(Stack, _, p6, p7): string
	-- upvalues: getStackTraceLines (ref), CleanLoadStringStackFunction (copy)
	local StackTraceLines = getStackTraceLines(Stack, p6)
	
	local List = {}
	
	for _, stackTraceLine in StackTraceLines do
		if stackTraceLine ~= nil and stackTraceLine ~= "" then
			table.insert(List, "      " .. CleanLoadStringStackFunction(if stackTraceLine:find("%s*at.*%(?:%d*:%d*%)?") or stackTraceLine:find("%s*at.*%(?native%)?") then (stackTraceLine or ""):match("^%s*(.-)%s*$") else stackTraceLine))
		end
	end
	return string.format("\n%s", (table.concat(List, "\n")))
end

local function formatResultsErrors(List, p8, p9, p10): string?
	-- upvalues: Callback (ref), DimFunction (copy), Callback1 (ref), ChalkLuaModule (copy), v1 (copy)
	local List1 = {}
	
	for _, Result in List do
		for _, failureMessage in Result.failureMessages do
			table.insert(List1, { content = failureMessage, result = Result })
		end
	end
	if #List1 == 0 then
		return nil
	end
	local List2 = {}
	
	for _, value in List1 do
		local Result1 = value.result
		local CallbackResult = Callback(value.content)
		local Stack = CallbackResult.stack
		local Text: string = if p9.noStackTrace then "" else DimFunction(Callback1(Stack, p8, p9, p10)) .. "\n"
		local Parts = string.split(CallbackResult.message, "\n")
		
		for i, part in Parts do
			Parts[i] = "    " .. part
		end
		table.insert(List2, (ChalkLuaModule.bold(ChalkLuaModule.red("  " .. v1 .. table.concat(Result1.ancestorTitles, " › ") .. (if #Result1.ancestorTitles > 0 then " › " else "") .. Result1.title)) .. "\n") .. "\n" .. table.concat(Parts, "\n") .. "\n" .. Text)
	end
	return table.concat(List2, "\n")
end

local function removeBlankErrorLine(Text: string)
	local List = {}
	
	for _, value in string.split(Text, "\n") do
		if not value:find("^Error:?%s*$") then
			table.insert(List, value)
		end
	end
	return (table.concat(List, "\n"):match("^(.-)%s*$"))
end

Callback = function(Content)
	-- upvalues: RegExpModule (copy), removeBlankErrorLine (copy)
	if not Content then
		return { message = "", stack = "" }
	end
	local ExecResult = RegExpModule("^(?:Error: )?([\\s\\S]*?(?=\\n\\s*LoadedCode.*:\\d*)|\\s*.*)([\\s\\S]*)$"):exec(Content)
	
	if not ExecResult then
		error("If you hit this error, the regex above is buggy.")
	end
	return {
		message = removeBlankErrorLine(ExecResult[2]),
		stack = removeBlankErrorLine(ExecResult[3])
	}
end

return {
	indentAllLines = function(Text: string, p11): string
		local Parts = string.split(Text, "\n")
		
		for i, part in Parts do
			Parts[i] = (p11 or "") .. part
		end
		return table.concat(Parts, "\n")
	end,
	formatExecError = formatExecError,
	getStackTraceLines = getStackTraceLines,
	formatStackTrace = Callback1,
	formatResultsErrors = formatResultsErrors,
	separateMessageFromStack = Callback
}