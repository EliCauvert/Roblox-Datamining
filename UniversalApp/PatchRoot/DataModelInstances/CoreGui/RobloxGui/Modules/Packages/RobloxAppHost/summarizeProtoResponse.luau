local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local HttpService = game:GetService("HttpService")
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local SignalsModule = require(Parent.Signals)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local SduiLoggerModule = require(Parent.SduiBuilder.SduiLogger)
local v1 = nil

local function declarationsByPath()
	-- upvalues: v1 (ref), Parent (copy)
	if v1 then
		return v1
	end
	local t = {}
	
	for _, child in Parent:GetChildren() do
		local Generated = child:FindFirstChild("Generated")
		local Child = if Generated then Generated:FindFirstChild(`{child.Name}Definition`) else nil
		
		if Child and Child:IsA("ModuleScript") then
			local Success, Result = pcall(require, Child)
			local Request = if Success and type(Result) == "table" and type(Result.data) == "table" then Result.data.request else nil
			local SduiPage = if Success and type(Result) == "table" and type(Result.sduiPage) == "table" then Result.sduiPage else nil
			local Proto = if SduiPage then SduiPage.proto else nil
			
			if type(Request) == "table" and Request.encoding == "protobuf" and type(Proto) == "table" and SduiPage and type(SduiPage.surfaceKey) == "string" then
				t[Request.path] = {
					proto = Proto,
					surfaceKey = SduiPage.surfaceKey,
					enableTemplateCache = SduiPage.enableTemplateCache == true,
					streamed = Request.isStreaming == true
				}
			end
		end
	end
	v1 = t
	
	return t
end

local function _(p1)
	-- upvalues: Parent (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	
	for i in string.gmatch(p1.package, "[^.]+") do
		ServiceContractsProtoModule = ServiceContractsProtoModule[i]
	end
	return ServiceContractsProtoModule[p1.response]
end

local function describeLists(p2, Identifier, List)
	-- upvalues: describeLists (copy)
	local List1 = {}
	local PropSignals = p2.propSignals or {}
	for propSignal in PropSignals do
		table.insert(List1, propSignal)
	end
	table.sort(List1)
	
	for _, value in List1 do
		local v2 = p2.propSignals[value](false)
		local Data = if type(v2) == "table" and type(v2.data) == "table" then v2.data else {}
		
		if type(Data[1]) == "table" then
			local List2 = {}
			
			for i, entry in Data do
				table.insert(List2, entry.identifier or tostring(i))
			end
			table.insert(List, `  {Identifier}.{value} entry_order: {table.concat(List2, ", ")}`)
			
			for i1, entry1 in Data do
				table.insert(List, `  {List2[i1]}: {(if entry1.errorContext then entry1.errorContext.rctPath else nil) or entry1.componentType} is_placeholder={entry1.isPlaceholder == true}`)
			end
		end
	end
	local NestedComponentConfigs = p2.nestedComponentConfigs or {}
	for i2, nestedComponentConfig in NestedComponentConfigs do
		describeLists(nestedComponentConfig, `{Identifier}.{i2}`, List)
	end
end

local function describeFeed(Decoded, ConfigCacheKey, p3)
	-- upvalues: GetSduiProtobufResponseHelpersFunction (copy), SduiLoggerModule (copy), HandleSduiApiResponseModule (copy), SignalsModule (copy), describeLists (copy)
	local SduiProtobufResponseHelpers = GetSduiProtobufResponseHelpersFunction()
	local t = {}
	local List = {}
	local ReportError = SduiLoggerModule.reportError
	
	function SduiLoggerModule.reportError(p4, p5, _)
		-- upvalues: List (copy)
		table.insert(List, `  the builder reported {p4}: {(if type(p5) == "table" then p5.message else nil) or ""}`)
	end
	
	local List1 = {}
	local Success, Result = pcall(function()
		-- upvalues: HandleSduiApiResponseModule (upval), Decoded (copy), p3 (copy), ConfigCacheKey (copy), SduiProtobufResponseHelpers (copy), t (copy), SignalsModule (upval), describeLists (upval), List1 (copy)
		local HandleSduiApiResponseModuleResult = HandleSduiApiResponseModule(Decoded, {
			allowNoConfigsBuilt = true,
			surfaceKey = p3.surfaceKey,
			configCacheKey = ConfigCacheKey,
			enableTemplateCache = p3.enableTemplateCache,
			parseTemplateEntriesFromResponse = function(p4, p5)
				-- upvalues: SduiProtobufResponseHelpers (upval)
				local _, ParseTemplateEntriesFromResponseResult2 = SduiProtobufResponseHelpers.parseTemplateEntriesFromResponse(p4, p5)
				
				return {}, ParseTemplateEntriesFromResponseResult2, {}
			end,
			parseLocalizedLiteralsFromResponse = function(_)
				return nil
			end,
			parsePageEntriesFromResponse = SduiProtobufResponseHelpers.parsePageEntriesFromResponse,
			getInputDataSignalsForRequest = function(Key)
				-- upvalues: t (upval), SignalsModule (upval)
				if t[Key] == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					t[Key] = { get = Signal, set = Signal2 }
				end
				return t[Key]
			end
		})
		local List = {}
		
		for i in HandleSduiApiResponseModuleResult do
			table.insert(List, i)
		end
		table.sort(List)
		
		for _, value in List do
			describeLists(HandleSduiApiResponseModuleResult[value].config, HandleSduiApiResponseModuleResult[value].identifier or value, List1)
		end
	end)
	SduiLoggerModule.reportError = ReportError
	
	if not Success then
		table.insert(List1, `  the page's builder failed: {Result}`)
	end
	for _, value in List do
		table.insert(List1, value)
	end
	return List1
end

return {
	decodedFrames = function(p4, p5)
		-- upvalues: declarationsByPath (copy), GetSduiProtobufResponseHelpersFunction (copy), Parent (copy), HttpService (copy)
		local DeclarationsByPathResultEntry = declarationsByPath()[p4]
		
		if DeclarationsByPathResultEntry == nil or not DeclarationsByPathResultEntry.streamed then
			return nil
		end
		local MakeProtoResponseDecoderFunction = GetSduiProtobufResponseHelpersFunction().makeProtoResponseDecoder
		local Proto = DeclarationsByPathResultEntry.proto
		local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
		
		for i in string.gmatch(Proto.package, "[^.]+") do
			ServiceContractsProtoModule = ServiceContractsProtoModule[i]
		end
		local ProtoResponseDecoder = MakeProtoResponseDecoderFunction(ServiceContractsProtoModule[Proto.response])
		local Success, Result, Result3 = pcall(require(Parent.SduiPage.Streaming.SduiStreamingResponseUtilities).extractFrames, p5)
		
		if not Success or Result3 ~= "" or #Result == 0 then
			return nil
		end
		local DecodedTableHasNoJSONForms = {}
		
		for _, value in Result do
			local Success1, Result1 = pcall(ProtoResponseDecoder, value)
			
			if not Success1 then
				return nil
			end
			local Success2, Result2 = pcall(HttpService.JSONEncode, HttpService, Result1)
			table.insert(DecodedTableHasNoJSONForms, if Success2 then Result2 else "<decoded table has no JSON form>")
		end
		return DecodedTableHasNoJSONForms
	end,
	summarize = function(ConfigCacheKey, p6)
		-- upvalues: declarationsByPath (copy), GetSduiProtobufResponseHelpersFunction (copy), Parent (copy), describeFeed (copy)
		local DeclarationsByPathResultEntry = declarationsByPath()[ConfigCacheKey]
		
		if DeclarationsByPathResultEntry == nil then
			return nil
		end
		local Proto = DeclarationsByPathResultEntry.proto
		local MakeProtoResponseDecoderFunction = GetSduiProtobufResponseHelpersFunction().makeProtoResponseDecoder
		local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
		
		for i in string.gmatch(Proto.package, "[^.]+") do
			ServiceContractsProtoModule = ServiceContractsProtoModule[i]
		end
		local Success, Result = pcall(MakeProtoResponseDecoderFunction(ServiceContractsProtoModule[Proto.response]), p6)
		
		if not Success then
			return nil
		end
		local List = { `{ConfigCacheKey} ({Proto.response})` }
		
		for _, value in describeFeed(Result, ConfigCacheKey, DeclarationsByPathResultEntry) do
			table.insert(List, value)
		end
		return { line = table.concat(List, "\n"), decoded = Result }
	end,
	protoOf = function(p7)
		-- upvalues: declarationsByPath (copy)
		local DeclarationsByPathResultEntry = declarationsByPath()[p7]
		
		return if DeclarationsByPathResultEntry then DeclarationsByPathResultEntry.proto else nil
	end,
	decodedJson = function(p7, p8)
		-- upvalues: declarationsByPath (copy), GetSduiProtobufResponseHelpersFunction (copy), Parent (copy), HttpService (copy)
		local DeclarationsByPathResultEntry = declarationsByPath()[p7]
		
		if DeclarationsByPathResultEntry == nil then
			return nil
		end
		local MakeProtoResponseDecoderFunction = GetSduiProtobufResponseHelpersFunction().makeProtoResponseDecoder
		local Proto = DeclarationsByPathResultEntry.proto
		local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
		
		for i in string.gmatch(Proto.package, "[^.]+") do
			ServiceContractsProtoModule = ServiceContractsProtoModule[i]
		end
		local Success, Result = pcall(MakeProtoResponseDecoderFunction(ServiceContractsProtoModule[Proto.response]), p8)
		
		if Success then
			local Success1, Result1 = pcall(HttpService.JSONEncode, HttpService, Result)
			
			return if Success1 then Result1 else "<decoded table has no JSON form>"
		else
			return nil
		end
	end,
	toJson = function(p9)
		-- upvalues: HttpService (copy)
		local Success, Result = pcall(HttpService.JSONEncode, HttpService, p9)
		
		return if Success then Result else "<decoded table has no JSON form>"
	end
}