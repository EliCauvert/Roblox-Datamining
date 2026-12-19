local Parent = script:FindFirstAncestor("SduiPage").Parent
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers

local function resolvePackage(Text: string)
	-- upvalues: Parent (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	
	for i in string.gmatch(Text, "[^%.]+") do
		ServiceContractsProtoModule = ServiceContractsProtoModule[i]
		assert(ServiceContractsProtoModule ~= nil, `ServiceContractsProto has no {Text}`)
	end
	return ServiceContractsProtoModule
end

return table.freeze({
	resolvePackage = resolvePackage,
	resolveMessage = function(p1, p2)
		-- upvalues: resolvePackage (copy)
		local ResolvePackageResultEntry = resolvePackage(p1)[p2]
		assert(ResolvePackageResultEntry ~= nil, `ServiceContractsProto {p1} has no {p2}`)
		
		return ResolvePackageResultEntry
	end,
	resolveRequest = function(p1, p2)
		-- upvalues: resolvePackage (copy)
		local ResolvePackageResultEntry = resolvePackage(p1)[p2]
		assert(ResolvePackageResultEntry ~= nil, `ServiceContractsProto {p1} has no {p2}`)
		
		return ResolvePackageResultEntry
	end,
	bodyDecoder = function(p1)
		-- upvalues: GetSduiProtobufResponseHelpersFunction (copy)
		local ProtoResponseDecoder = GetSduiProtobufResponseHelpersFunction().makeProtoResponseDecoder(p1)
		
		return function(p2)
			-- upvalues: ProtoResponseDecoder (copy)
			if type(p2) == "string" or typeof(p2) == "buffer" then
				return ProtoResponseDecoder(p2)
			else
				error("A protobuf response body arrived as a parsed value, not bytes", 0)
			end
		end
	end
})