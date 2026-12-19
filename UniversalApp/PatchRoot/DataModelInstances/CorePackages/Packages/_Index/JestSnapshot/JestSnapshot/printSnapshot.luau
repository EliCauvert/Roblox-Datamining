local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error = LuauPolyfillModule.Error
local InstanceofFunction = LuauPolyfillModule.instanceof
local String1 = LuauPolyfillModule.String
local ChalkLuaModule = require(Parent1.ChalkLua)
local GetObjectSubsetFunction = require(Parent1.RobloxShared).expect.getObjectSubset
local JestDiffModule = require(Parent1.JestDiff)
local DIFFDELETE = JestDiffModule.DIFF_DELETE
local DIFFEQUAL = JestDiffModule.DIFF_EQUAL
local DIFFINSERT = JestDiffModule.DIFF_INSERT
local DiffLinesUnifiedFunction = JestDiffModule.diffLinesUnified
local DiffLinesUnified2Function = JestDiffModule.diffLinesUnified2
local DiffStringsRawFunction = JestDiffModule.diffStringsRaw
local DiffStringsUnifiedFunction = JestDiffModule.diffStringsUnified
local JestGetTypeModule = require(Parent1.JestGetType)
local GetTypeFunction = JestGetTypeModule.getType
local IsPrimitiveFunction = JestGetTypeModule.isPrimitive
local JestMatcherUtilsModule = require(Parent1.JestMatcherUtils)
local BOLDWEIGHT = JestMatcherUtilsModule.BOLD_WEIGHT
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local INVERTEDCOLORFunction = JestMatcherUtilsModule.INVERTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local GetLabelPrinterFunction = JestMatcherUtilsModule.getLabelPrinter
local MatcherHintFunction = JestMatcherUtilsModule.matcherHint
local FormatFunction = require(Parent1.PrettyFormat).format
local ColorsModule = require(Parent.colors)
local ABackground2 = ColorsModule.aBackground2
local ABackground3 = ColorsModule.aBackground3
local AForeground2 = ColorsModule.aForeground2
local AForeground3 = ColorsModule.aForeground3
local BBackground2 = ColorsModule.bBackground2
local BBackground3 = ColorsModule.bBackground3
local BForeground2 = ColorsModule.bForeground2
local BForeground3 = ColorsModule.bForeground3
local DedentLinesModule = require(Parent.dedentLines)
local _ = require(Parent.types)
local UtilsModule = require(Parent.utils)
local DeserializeStringFunction = UtilsModule.deserializeString
local MinifyFunction = UtilsModule.minify
local SerializeFunction = UtilsModule.serialize

local function getSnapshotColorForChalkInstance(ChalkLuaModule1): string
	-- upvalues: AForeground3 (copy), ABackground3 (copy), AForeground2 (copy), ABackground2 (copy), ChalkLuaModule (copy)
	local Level = ChalkLuaModule1.level
	
	return if Level == 3 then ChalkLuaModule1.rgb(AForeground3[1], AForeground3[2], AForeground3[3]) .. ChalkLuaModule1.bgRgb(ABackground3[1], ABackground3[2], ABackground3[3]) elseif Level == 2 then ChalkLuaModule1.ansi256(AForeground2) .. ChalkLuaModule1.bgAnsi256(ABackground2) else ChalkLuaModule1.magenta .. ChalkLuaModule.bgYellowBright
end

local function getReceivedColorForChalkInstance(ChalkLuaModule1): string
	-- upvalues: BForeground3 (copy), BBackground3 (copy), BForeground2 (copy), BBackground2 (copy), ChalkLuaModule (copy)
	local Level = ChalkLuaModule1.level
	
	return if Level == 3 then ChalkLuaModule1.rgb(BForeground3[1], BForeground3[2], BForeground3[3]) .. ChalkLuaModule1.bgRgb(BBackground3[1], BBackground3[2], BBackground3[3]) elseif Level == 2 then ChalkLuaModule1.ansi256(BForeground2) .. ChalkLuaModule1.bgAnsi256(BBackground2) else ChalkLuaModule1.cyan .. ChalkLuaModule.bgWhiteBright
end

local Callback: string = getSnapshotColorForChalkInstance(ChalkLuaModule)
local Callback1: string = getReceivedColorForChalkInstance(ChalkLuaModule)

local function noColor(p1)
	return p1
end

local function _(p1, p2, p3)
	-- upvalues: Array (copy), DIFFEQUAL (copy), INVERTEDCOLORFunction (copy)
	return Array.reduce(p1, function(Text, Entry): string
		-- upvalues: DIFFEQUAL (upval), p2 (copy), p3 (copy), INVERTEDCOLORFunction (upval)
		local Text1: string = Text
		
		if Entry[1] == DIFFEQUAL then
			Text1 = Text .. Entry[2]
			
			return Text1
		end
		if Entry[1] == p2 then
			if p3 then
				Text1 ..= INVERTEDCOLORFunction(Entry[2])
				
				return Text1
			end
			Text1 ..= Entry[2]
		end
		return Text1
	end, "")
end

local function isLineDiffable(p1): boolean
	-- upvalues: GetTypeFunction (copy), IsPrimitiveFunction (copy), InstanceofFunction (copy), Error (copy)
	local Type = GetTypeFunction(p1)
	
	return if IsPrimitiveFunction(p1) then typeof(p1) == "string" else Type ~= "DateTime" and Type ~= "function" and Type ~= "regexp" and (not InstanceofFunction(p1, Error) and (Type ~= "table" or typeof(p1.asymmetricMatch) ~= "function"))
end

return {
	HINT_ARG = "hint",
	SNAPSHOT_ARG = "snapshot",
	PROPERTIES_ARG = "properties",
	getSnapshotColorForChalkInstance = getSnapshotColorForChalkInstance,
	getReceivedColorForChalkInstance = getReceivedColorForChalkInstance,
	aSnapshotColor = Callback,
	bReceivedColor = Callback1,
	noColor = noColor,
	matcherHintFromConfig = function(p1, p2)
		-- upvalues: Callback1 (copy), noColor (copy), BOLDWEIGHT (copy), Callback (copy), MatcherHintFunction (copy)
		local Context = p1.context
		local Hint = p1.hint
		local InlineSnapshot = p1.inlineSnapshot
		local MatcherName = p1.matcherName
		local Properties = p1.properties
		local config = { isNot = Context.isNot, promise = Context.promise }
		
		if p2 then
			config.receivedColor = Callback1
		end
		local v1 = ""
		
		if typeof(Properties) == "table" then
			v1 = "properties"
			
			if p2 then
				config.expectedColor = noColor
			end
			if typeof(Hint) == "string" and #Hint ~= 0 then
				config.secondArgument = "hint"
				config.secondArgumentColor = BOLDWEIGHT
			elseif typeof(InlineSnapshot) == "string" then
				config.secondArgument = "snapshot"
				
				if p2 then
					config.secondArgumentColor = Callback
				else
					config.secondArgumentColor = noColor
				end
			end
		elseif typeof(Hint) == "string" and #Hint ~= 0 then
			v1 = "hint"
			config.expectedColor = BOLDWEIGHT
		elseif typeof(InlineSnapshot) == "string" then
			v1 = "snapshot"
			
			if p2 then
				config.expectedColor = Callback
			end
		end
		return MatcherHintFunction(MatcherName, nil, v1, config)
	end,
	printExpected = function(p1)
		-- upvalues: EXPECTEDCOLORFunction (copy), MinifyFunction (copy)
		return EXPECTEDCOLORFunction(MinifyFunction(p1))
	end,
	printReceived = function(p1)
		-- upvalues: RECEIVEDCOLORFunction (copy), MinifyFunction (copy)
		return RECEIVEDCOLORFunction(MinifyFunction(p1))
	end,
	printPropertiesAndReceived = function(p1, p2, Expand)
		-- upvalues: isLineDiffable (copy), DiffLinesUnifiedFunction (copy), SerializeFunction (copy), GetObjectSubsetFunction (copy), EXPECTEDCOLORFunction (copy), RECEIVEDCOLORFunction (copy), ChalkLuaModule (copy), GetLabelPrinterFunction (copy), MinifyFunction (copy)
		if isLineDiffable(p1) and isLineDiffable(p2) then
			return DiffLinesUnifiedFunction(SerializeFunction(p1):split("\n"), SerializeFunction(GetObjectSubsetFunction(p2, p1)):split("\n"), {
				aAnnotation = "Expected properties",
				bAnnotation = "Received value",
				includeChangeCounts = true,
				aColor = EXPECTEDCOLORFunction,
				bColor = RECEIVEDCOLORFunction,
				changeLineTrailingSpaceColor = ChalkLuaModule.bgYellow,
				commonLineTrailingSpaceColor = ChalkLuaModule.bgYellow,
				emptyFirstOrLastLinePlaceholder = utf8.char(8629),
				expand = Expand
			})
		else
			local ExpectedProperties = GetLabelPrinterFunction("Expected properties", "Received value")
			
			return ExpectedProperties("Expected properties") .. EXPECTEDCOLORFunction(MinifyFunction(p1)) .. "\n" .. ExpectedProperties("Received value") .. RECEIVEDCOLORFunction(MinifyFunction(p2))
		end
	end,
	printSnapshotAndReceived = function(Text: string, Text1: string, p1, Expand)
		-- upvalues: Callback (copy), Callback1 (copy), noColor (copy), ChalkLuaModule (copy), String1 (copy), FormatFunction (copy), DiffStringsRawFunction (copy), Array (copy), DIFFEQUAL (copy), DIFFDELETE (copy), INVERTEDCOLORFunction (copy), DIFFINSERT (copy), GetLabelPrinterFunction (copy), DeserializeStringFunction (copy), DiffStringsUnifiedFunction (copy), DiffLinesUnifiedFunction (copy), isLineDiffable (copy), SerializeFunction (copy), DedentLinesModule (copy), DiffLinesUnified2Function (copy)
		local config = {
			aAnnotation = "Snapshot",
			bAnnotation = "Received",
			includeChangeCounts = true,
			aColor = Callback,
			bColor = Callback1,
			changeLineTrailingSpaceColor = noColor,
			commonLineTrailingSpaceColor = ChalkLuaModule.bgYellow,
			emptyFirstOrLastLinePlaceholder = utf8.char(8629),
			expand = Expand
		}
		
		if typeof(p1) == "string" then
			if #Text >= 2 and String1.startsWith(Text, "\"") and String1.endsWith(Text, "\"") and Text1 == FormatFunction(p1) then
				if Text:find("\n") or Text1:find("\n") then
					Text = DeserializeStringFunction(Text)
					Text1 = p1
				else
					local Text2: string = Text
					local Text3: string = Text1
					
					if #Text - 2 <= 20000 and #Text1 - 2 <= 20000 then
						local DiffStringsRawResult = DiffStringsRawFunction(string.sub(Text, 2, -2), string.sub(Text1, 2, -2), true)
						local SomeResult = Array.some(DiffStringsRawResult, function(Entry): boolean
							-- upvalues: DIFFEQUAL (upval)
							return Entry[1] == DIFFEQUAL
						end)
						Text2 = "\"" .. Array.reduce(DiffStringsRawResult, function(Text, Entry): string
							-- upvalues: DIFFEQUAL (upval), DIFFDELETE (copy), SomeResult (copy), INVERTEDCOLORFunction (upval)
							local Text1: string = Text
							
							if Entry[1] == DIFFEQUAL then
								Text1 = Text .. Entry[2]
								
								return Text1
							end
							if Entry[1] == DIFFDELETE then
								if SomeResult then
									Text1 ..= INVERTEDCOLORFunction(Entry[2])
									
									return Text1
								end
								Text1 ..= Entry[2]
							end
							return Text1
						end, "") .. "\""
						Text3 = "\"" .. Array.reduce(DiffStringsRawResult, function(Text, Entry): string
							-- upvalues: DIFFEQUAL (upval), DIFFINSERT (copy), SomeResult (copy), INVERTEDCOLORFunction (upval)
							local Text1: string = Text
							
							if Entry[1] == DIFFEQUAL then
								Text1 = Text .. Entry[2]
								
								return Text1
							end
							if Entry[1] == DIFFINSERT then
								if SomeResult then
									Text1 ..= INVERTEDCOLORFunction(Entry[2])
									
									return Text1
								end
								Text1 ..= Entry[2]
							end
							return Text1
						end, "") .. "\""
					end
					local Snapshot = GetLabelPrinterFunction("Snapshot", "Received")
					
					return Snapshot("Snapshot") .. Callback(Text2) .. "\n" .. Snapshot("Received") .. Callback1(Text3)
				end
			end
			return if #Text <= 20000 and #Text1 <= 20000 then DiffStringsUnifiedFunction(Text, Text1, config) else DiffLinesUnifiedFunction(Text:split("\n"), Text1:split("\n"), config)
		else
			if not isLineDiffable(p1) then
				local Snapshot = GetLabelPrinterFunction("Snapshot", "Received")
				
				return Snapshot("Snapshot") .. Callback(Text) .. "\n" .. Snapshot("Received") .. Callback1(Text1)
			end
			local v1 = Text:split("\n")
			local v2 = Text1:split("\n")
			local SerializeResult: string = SerializeFunction(p1, 0)
			
			if SerializeResult ~= Text1 then
				local DedentLinesModuleResult = DedentLinesModule(v1)
				
				if DedentLinesModuleResult ~= nil then
					return DiffLinesUnified2Function(v1, v2, DedentLinesModuleResult, SerializeResult:split("\n"), config)
				end
			end
			return DiffLinesUnifiedFunction(v1, v2, config)
		end
	end
}