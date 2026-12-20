local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent
local HubJsonReadsModule = require(script.Parent.HubJsonReads)
local EncodingService = game:GetService("EncodingService")

local function computeMapKey(Namespace, Key): string
	-- upvalues: EncodingService (copy)
	local BufferHash = EncodingService:ComputeBufferHash(buffer.fromstring(`{Namespace}/{Key}`), Enum.HashAlgorithm.Sha256)
	local Buffer1 = table.create(4)
	
	for i = 0, 3 do
		table.insert(Buffer1, string.format("%02x", (buffer.readu8(BufferHash, i))))
	end
	return table.concat(Buffer1)
end

local function fill(Tbl)
	-- upvalues: fill (copy), HubJsonReadsModule (copy), computeMapKey (copy)
	if typeof(Tbl) ~= "table" then
		return Tbl
	end
	local v1 = nil
	
	for i, value in Tbl do
		local FillResult = fill(value)
		
		if FillResult ~= value then
			v1 = v1 or table.clone(Tbl)
			v1[i] = FillResult
		end
	end
	local Tbl1 = v1 or Tbl
	local Tbl2 = Tbl1
	local Namespace = HubJsonReadsModule.textField(Tbl2, "namespace")
	local Key = HubJsonReadsModule.textField(Tbl2, "key")
	
	if Namespace ~= nil and Namespace ~= "" and Key ~= nil and Key ~= "" then
		local MapKey = computeMapKey(Namespace, Key)
		
		if (HubJsonReadsModule.field(Tbl2, "mapKey") or HubJsonReadsModule.field(Tbl2, "map_key")) ~= MapKey then
			if not v1 then
				Tbl1 = table.clone(Tbl1)
			end
			Tbl1.mapKey = MapKey
			Tbl1.map_key = nil
			Tbl2 = Tbl1
		end
	end
	return Tbl2
end

return table.freeze({ computeMapKey = computeMapKey, fill = fill })