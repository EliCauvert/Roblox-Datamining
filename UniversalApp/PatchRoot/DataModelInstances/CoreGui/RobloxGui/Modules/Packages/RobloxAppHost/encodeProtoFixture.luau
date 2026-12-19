local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local HttpService = game:GetService("HttpService")
local DecodeCapturedResponseModule = require(script.Parent.decodeCapturedResponse)
local EncodeStreamFrameModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.encodeStreamFrame)

local function encodeMessage(p1, p2, IsTable)
	-- upvalues: DecodeCapturedResponseModule (copy)
	return p1.encode(p1.jsonDecode(if IsTable then DecodeCapturedResponseModule(p2) else p2))
end

return function(p1, Input)
	-- upvalues: Parent (copy), HttpService (copy), EncodeStreamFrameModule (copy), encodeMessage (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	
	for i in string.gmatch(p1.package, "[^.]+") do
		ServiceContractsProtoModule = ServiceContractsProtoModule[i]
	end
	local ServiceContractsProtoModuleEntry = ServiceContractsProtoModule[p1.response]
	local Data = HttpService:JSONDecode(Input)
	local IsTable: boolean = type(Data) == "table" and type(Data.provenance) == "table"
	
	if p1.streamed and type(Data) == "table" and type(Data.frames) == "table" then
		local List = {}
		
		for _, frame in Data.frames do
			table.insert(List, EncodeStreamFrameModule(buffer.tostring(encodeMessage(ServiceContractsProtoModuleEntry, frame, IsTable))))
		end
		return table.concat(List), List
	else
		local Text = buffer.tostring(encodeMessage(ServiceContractsProtoModuleEntry, Data, IsTable))
		
		if p1.streamed then
			local EncodeStreamFrameModuleResult: string = EncodeStreamFrameModule(Text)
			local EndIndex = #EncodeStreamFrameModuleResult // 2
			
			return EncodeStreamFrameModuleResult, {
				string.sub(EncodeStreamFrameModuleResult, 1, EndIndex),
				(string.sub(EncodeStreamFrameModuleResult, EndIndex + 1))
			}
		else
			return Text, nil
		end
	end
end