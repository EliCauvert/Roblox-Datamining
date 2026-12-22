local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HttpService = game:GetService("HttpService")
local EncodeProtoFixtureModule = require(RobloxAppHost.encodeProtoFixture)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)

local function _(p1)
	-- upvalues: ServiceContractsProtoModule (copy)
	local ServiceContractsProtoModule1 = ServiceContractsProtoModule
	
	for i in string.gmatch(p1.package, "[^.]+") do
		ServiceContractsProtoModule1 = ServiceContractsProtoModule1[i]
	end
	return ServiceContractsProtoModule1[p1.response]
end

local function isDefault(Enabled): boolean
	-- upvalues: isDefault (copy)
	if type(Enabled) ~= "table" then
		return Enabled == "" or (Enabled == false or Enabled == 0)
	end
	for _, value in Enabled do
		if not isDefault(value) then
			return false
		end
	end
	return true
end

local function firstDifference(List, List1, p2)
	-- upvalues: HttpService (copy), firstDifference (copy), isDefault (copy)
	if type(List) ~= "table" or type(List1) ~= "table" then
		return if List == List1 then nil else `{p2}: {HttpService:JSONEncode(List)} vs {HttpService:JSONEncode(List1)}`
	end
	local FirstDifferenceResult = nil
	for i, value in List do
		FirstDifferenceResult = firstDifference(value, List1[i], `{p2}.{i}`)
		
		if FirstDifferenceResult ~= nil then
			return FirstDifferenceResult
		end
	end
	for i1, value1 in List1 do
		if List[i1] == nil and not isDefault(value1) then
			return `{p2}.{i1}: not in the recording`
		end
	end
	return nil
end

DescribeFunction("RobloxAppHost.encodeProtoFixture decodeCapturedResponse", function()
	-- upvalues: ItFunction (copy), Parent (copy), EncodeProtoFixtureModule (copy), GetSduiProtobufResponseHelpersFunction (copy), ServiceContractsProtoModule (copy), HttpService (copy), ExpectFunction (copy), firstDifference (copy)
	for _, value in { "Charts", "ChartsSortDetail" } do
		ItFunction(`encodes the {value} recording to bytes that decode back to it`, function()
			-- upvalues: Parent (upval), value (copy), EncodeProtoFixtureModule (upval), GetSduiProtobufResponseHelpersFunction (upval), ServiceContractsProtoModule (upval), HttpService (upval), ExpectFunction (upval), firstDifference (upval)
			local Fixtures = require(Parent.PageFixtures.PageFixtures)[value].fixtures
			local Response = Fixtures.load().response
			local EncodeProtoFixtureModuleResult = EncodeProtoFixtureModule(Fixtures.proto, Response)
			local MakeProtoResponseDecoderFunction = GetSduiProtobufResponseHelpersFunction().makeProtoResponseDecoder
			local Proto = Fixtures.proto
			local ServiceContractsProtoModule1 = ServiceContractsProtoModule
			
			for i in string.gmatch(Proto.package, "[^.]+") do
				ServiceContractsProtoModule1 = ServiceContractsProtoModule1[i]
			end
			local Input = MakeProtoResponseDecoderFunction(ServiceContractsProtoModule1[Proto.response])(EncodeProtoFixtureModuleResult)
			local Data = HttpService:JSONDecode(Response)
			Data.provenance = nil
			ExpectFunction((firstDifference(Data, HttpService:JSONDecode(HttpService:JSONEncode(Input)), ""))).toBeNil()
		end)
	end
end)
DescribeFunction("RobloxAppHost.decodeCapturedResponse", function()
	-- upvalues: RobloxAppHost (copy), ItFunction (copy), ExpectFunction (copy)
	local DecodeCapturedResponseModule = require(RobloxAppHost.decodeCapturedResponse)
	ItFunction("unwraps a oneof wrapper into a key of the message", function()
		-- upvalues: ExpectFunction (upval), DecodeCapturedResponseModule (copy)
		ExpectFunction(DecodeCapturedResponseModule({ other = 1, kind = { type = "string_value", value = "a" } })).toEqual({ string_value = "a", other = 1 })
	end)
	ItFunction("leaves a message whose own fields are named type and value alone", function()
		-- upvalues: ExpectFunction (upval), DecodeCapturedResponseModule (copy)
		local config = {
			shape = { type = "CIRCLE", value = "3" },
			count = { type = "ROUND", value = 1 }
		}
		ExpectFunction(DecodeCapturedResponseModule(config)).toEqual(config)
	end)
	ItFunction("leaves a table with more than the type and value keys alone", function()
		-- upvalues: ExpectFunction (upval), DecodeCapturedResponseModule (copy)
		local config = { field = { type = "literal", value = 1, extra = true } }
		ExpectFunction(DecodeCapturedResponseModule(config)).toEqual(config)
	end)
end)