local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local EncodingService = game:GetService("EncodingService")

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema.UiComponentSchema
end

return (table.freeze({
	decodeBundled = function(p1)
		-- upvalues: EncodingService (copy), Parent (copy)
		local Buf = buffer.fromstring(p1.body)
		
		if p1.compression == "zstd" then
			Buf = EncodingService:DecompressBuffer(Buf, Enum.CompressionAlgorithm.Zstd)
		end
		return require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema.UiComponentSchema.decode(Buf)
	end,
	encode = function(p1): string
		-- upvalues: Parent (copy), EncodingService (copy)
		return buffer.tostring(EncodingService:Base64Encode(require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema.UiComponentSchema.new({ kind = { type = p1.kind.type, value = p1.kind.value } }):encode()))
	end,
	decode = function(p1)
		-- upvalues: Parent (copy), EncodingService (copy)
		return require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema.UiComponentSchema.decode(EncodingService:Base64Decode(buffer.fromstring(p1)))
	end
}))