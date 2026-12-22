local v1 = script
local Parent = v1.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local InstanceofFunction = LuauPolyfillModule.instanceof
local AssertionError = LuauPolyfillModule.AssertionError
local CleanLoadStringStackFunction = require(Parent.RobloxShared).cleanLoadStringStack
local GetTypeFunction = require(Parent.JestGetType).getType
local JestMatcherUtilsModule = require(Parent.JestMatcherUtils)
local BOLDWEIGHTFunction = JestMatcherUtilsModule.BOLD_WEIGHT
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local MatcherErrorMessageFunction = JestMatcherUtilsModule.matcherErrorMessage
local MatcherHintFunction = JestMatcherUtilsModule.matcherHint
local PrintWithTypeFunction = JestMatcherUtilsModule.printWithType
local Stringify = JestMatcherUtilsModule.stringify
local SnapshotResolverModule = require(script.SnapshotResolver)
local EXTENSION = SnapshotResolverModule.EXTENSION
local BuildSnapshotResolver = SnapshotResolverModule.buildSnapshotResolver
local IsSnapshotPath = SnapshotResolverModule.isSnapshotPath
local Default = require(v1.State).default
local PluginsModule = require(v1.plugins)
local AddSerializer = PluginsModule.addSerializer
local GetSerializers = PluginsModule.getSerializers
local PrintSnapshotModule = require(v1.printSnapshot)
local PROPERTIESARG = PrintSnapshotModule.PROPERTIES_ARG
local BReceivedColorFunction = PrintSnapshotModule.bReceivedColor
local MatcherHintFromConfigFunction = PrintSnapshotModule.matcherHintFromConfig
local PrintExpected = PrintSnapshotModule.printExpected
local PrintPropertiesAndReceivedFunction = PrintSnapshotModule.printPropertiesAndReceived
local PrintReceived = PrintSnapshotModule.printReceived
local PrintSnapshotAndReceivedFunction = PrintSnapshotModule.printSnapshotAndReceived
local _ = require(v1.types)
local UtilsModule = require(v1.utils)
local Callback = nil
local Callback1 = nil
local Text = "Snapshot matchers cannot be used with " .. BOLDWEIGHTFunction("never")

local function printSnapshotName(CurrentTestName, Hint, Count): string
	-- upvalues: UtilsModule (copy), BOLDWEIGHTFunction (copy)
	local CurrentTestName1 = CurrentTestName or ""
	local Hint1 = Hint or ""
	local IsNotLengthMatch = CurrentTestName1:len() ~= 0
	local v2 = #Hint1 ~= 0
	local Text = "Snapshot name: `"
	
	if IsNotLengthMatch then
		Text ..= UtilsModule.escapeBacktickString(CurrentTestName1)
	end
	if IsNotLengthMatch and v2 then
		Text ..= ": "
	end
	if v2 then
		Text ..= BOLDWEIGHTFunction(UtilsModule.escapeBacktickString(Hint1))
	end
	return Text .. " " .. Count .. "`"
end

local function toMatchSnapshot(...)
	-- upvalues: PrintWithTypeFunction (copy), PrintExpected (copy), BOLDWEIGHTFunction (copy), AssertionError (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PROPERTIESARG (copy), EXPECTEDCOLORFunction (copy), Callback (ref)
	local list = { ... }
	local Entry = list[1]
	local Entry1 = list[2]
	local Entry2 = list[3]
	local Entry3 = list[4]
	local Properties = nil
	local Selected: number = select("#", ...)
	
	if Selected == 3 and typeof(Entry2) == "string" then
		Entry3 = Entry2
	elseif Selected >= 3 then
		if typeof(Entry2) ~= "table" or typeof(Entry2) == nil then
			local config = { isNot = Entry.isNot, promise = Entry.promise }
			local ExpectedProperties = PrintWithTypeFunction("Expected properties", Entry2, PrintExpected)
			
			if Selected == 4 then
				config.secondArgument = "hint"
				config.secondArgumentColor = BOLDWEIGHTFunction
				
				if Entry2 == nil then
					ExpectedProperties ..= "\n\nTo provide a hint without properties: toMatchSnapshot('hint')"
				end
			end
			error(AssertionError.new({
				message = MatcherErrorMessageFunction(MatcherHintFunction("toMatchSnapshot", nil, PROPERTIESARG, config), "Expected " .. EXPECTEDCOLORFunction("properties") .. " must be an object", ExpectedProperties)
			}))
		end
		Properties = Entry2
	end
	return Callback({
		isInline = false,
		matcherName = "toMatchSnapshot",
		context = Entry,
		hint = Entry3,
		properties = Properties,
		received = Entry1
	})
end

Callback = function(p1)
	-- upvalues: AssertionError (copy), MatcherErrorMessageFunction (copy), MatcherHintFromConfigFunction (copy), Text (copy), PrintWithTypeFunction (copy), Stringify (copy), GetTypeFunction (copy), RECEIVEDCOLORFunction (copy), EXPECTEDCOLORFunction (copy), PrintReceived (copy), printSnapshotName (copy), PrintPropertiesAndReceivedFunction (copy), UtilsModule (copy), BOLDWEIGHTFunction (copy), BReceivedColorFunction (copy), PrintSnapshotAndReceivedFunction (copy)
	local Context = p1.context
	local Hint = p1.hint
	local InlineSnapshot = p1.inlineSnapshot
	local IsInline = p1.isInline
	local MatcherName = p1.matcherName
	local Properties = p1.properties
	local Received = p1.received
	local CurrentTestName = Context.currentTestName
	local SnapshotState = Context.snapshotState
	
	if Context.isNot then
		error(AssertionError.new({
			message = MatcherErrorMessageFunction(MatcherHintFromConfigFunction(p1, false), Text)
		}))
	end
	if SnapshotState == nil then
		error(AssertionError.new({
			message = MatcherHintFromConfigFunction(p1, false) .. "\n\n" .. "Snapshot state must be initialized" .. "\n\n" .. PrintWithTypeFunction("Snapshot state", SnapshotState, Stringify)
		}))
	end
	local Text1 = if CurrentTestName and Hint then CurrentTestName .. ": " .. Hint else CurrentTestName or ""
	
	if typeof(Properties) == "table" then
		if Received == nil or typeof(Received) ~= "table" and GetTypeFunction(Received) ~= "Instance" then
			error(AssertionError.new({
				message = MatcherErrorMessageFunction(MatcherHintFromConfigFunction(p1, false), RECEIVEDCOLORFunction("received") .. " value must be an object when the matcher has " .. EXPECTEDCOLORFunction("properties"), PrintWithTypeFunction("Received", Received, PrintReceived))
			}))
		end
		if not Context.equals(Received, Properties, {
			Context.utils.iterableEquality,
			Context.utils.subsetEquality
		}) then
			local D = SnapshotState:fail(Text1, Received):match("(%d+)$")
			local Number: number = if D == nil then 1 else tonumber(D)
			
			return {
				pass = false,
				message = function(): string
					-- upvalues: MatcherHintFromConfigFunction (upval), p1 (copy), printSnapshotName (upval), CurrentTestName (copy), Hint (copy), Number (copy), PrintPropertiesAndReceivedFunction (upval), Properties (copy), Received (ref), SnapshotState (copy)
					return MatcherHintFromConfigFunction(p1, false) .. "\n\n" .. printSnapshotName(CurrentTestName, Hint, Number) .. "\n\n" .. PrintPropertiesAndReceivedFunction(Properties, Received, SnapshotState.expand)
				end,
				name = MatcherName
			}
		end
		Received = UtilsModule.deepMerge(Received, Properties)
	end
	local MatchResult = SnapshotState:match({
		error = Context.error,
		inlineSnapshot = InlineSnapshot,
		isInline = IsInline,
		received = Received,
		testName = Text1
	})
	local Actual = MatchResult.actual
	local Count = MatchResult.count
	local Expected = MatchResult.expected
	
	return if MatchResult.pass then {
		pass = true,
		message = function(): string
			return ""
		end
	} else {
		pass = false,
		actual = Actual,
		expected = Expected,
		message = if Expected == nil then function(): string
			-- upvalues: MatcherHintFromConfigFunction (upval), p1 (copy), printSnapshotName (upval), CurrentTestName (copy), Hint (copy), Count (copy), BOLDWEIGHTFunction (upval), Actual (copy), BReceivedColorFunction (upval)
			local Text = MatcherHintFromConfigFunction(p1, true) .. "\n\n" .. printSnapshotName(CurrentTestName, Hint, Count) .. "\n\n" .. "New snapshot was " .. BOLDWEIGHTFunction("not written") .. ". The update flag " .. "must be explicitly passed to write a new snapshot.\n\n" .. "This is likely because this test is run in a continuous integration " .. "(CI) environment in which snapshots are not written by default.\n\n" .. "Received:"
			
			return (if Actual:find("\n") then Text .. "\n" else Text .. " ") .. BReceivedColorFunction(Actual)
		end else function(): string
			-- upvalues: MatcherHintFromConfigFunction (upval), p1 (copy), printSnapshotName (upval), CurrentTestName (copy), Hint (copy), Count (copy), PrintSnapshotAndReceivedFunction (upval), Expected (copy), Actual (copy), Received (ref), SnapshotState (copy)
			return MatcherHintFromConfigFunction(p1, true) .. "\n\n" .. printSnapshotName(CurrentTestName, Hint, Count) .. "\n\n" .. PrintSnapshotAndReceivedFunction(Expected, Actual, Received, SnapshotState.expand)
		end,
		name = MatcherName
	}
end

local function toThrowErrorMatchingSnapshot(Context, Received, Hint, p1)
	-- upvalues: Callback1 (ref)
	return Callback1({
		isInline = false,
		matcherName = "toThrowErrorMatchingSnapshot",
		context = Context,
		hint = Hint,
		received = Received
	}, p1)
end

Callback1 = function(p1, p2)
	-- upvalues: AssertionError (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceived (copy), MatcherHintFromConfigFunction (copy), Text (copy), InstanceofFunction (copy), Error1 (copy), CleanLoadStringStackFunction (copy), Callback (ref)
	local Context = p1.context
	local Hint = p1.hint
	local InlineSnapshot = p1.inlineSnapshot
	local IsInline = p1.isInline
	local MatcherName = p1.matcherName
	local ReceivedFunction = p1.received
	local IsNot = Context.isNot
	local Promise = Context.promise
	
	if not p2 and typeof(ReceivedFunction) ~= "function" then
		error(AssertionError.new({
			message = MatcherErrorMessageFunction(MatcherHintFunction(MatcherName, nil, "", { isNot = IsNot, promise = Promise }), RECEIVEDCOLORFunction("received") .. " value must be a function", PrintWithTypeFunction("Received", ReceivedFunction, PrintReceived))
		}))
	end
	if IsNot then
		error(AssertionError.new({
			message = MatcherErrorMessageFunction(MatcherHintFromConfigFunction(p1, false), Text)
		}))
	end
	local Message = nil
	
	if p2 then
		Message = ReceivedFunction
	else
		local Success, Result = pcall(function()
			-- upvalues: ReceivedFunction (copy)
			ReceivedFunction()
		end)
		
		if not Success then
			Message = Result
		end
	end
	if Message == nil then
		error(AssertionError.new({
			message = MatcherHintFromConfigFunction(p1, false) .. "\n\n" .. "Received function did not throw"
		}))
	end
	if InstanceofFunction(Message, Error1) or typeof(Message) == "table" and rawget(Message, "message") ~= nil then
		Message = Message.message
	elseif typeof(Message) ~= "string" then
		Message = tostring(Message)
	end
	return Callback({
		context = Context,
		hint = Hint,
		inlineSnapshot = InlineSnapshot,
		isInline = IsInline,
		matcherName = MatcherName,
		received = CleanLoadStringStackFunction(Message)
	})
end

return {
	EXTENSION = EXTENSION,
	SnapshotState = Default,
	addSerializer = AddSerializer,
	buildSnapshotResolver = BuildSnapshotResolver,
	getSerializers = GetSerializers,
	isSnapshotPath = IsSnapshotPath,
	toMatchSnapshot = toMatchSnapshot,
	toThrowErrorMatchingSnapshot = toThrowErrorMatchingSnapshot,
	utils = UtilsModule,
	plugins = require(v1.plugins)
}