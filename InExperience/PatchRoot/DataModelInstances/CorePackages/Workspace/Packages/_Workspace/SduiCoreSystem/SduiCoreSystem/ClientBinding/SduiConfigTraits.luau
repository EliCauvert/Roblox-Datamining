local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local ProtoVariableMapperModule = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({
	NestedComponentProp = true,
	LazyNestedComponentProp = true
})
local Frozen3 = table.freeze({
	NestedComponentListProp = true,
	LazyNestedComponentListProp = true
})
local self = setmetatable({}, { __mode = "k" })

local function readClientHints(Key)
	-- upvalues: Frozen (copy)
	local Value = Key.kind and Key.kind.value
	local Data = Value and (Value.shared and Value.shared.data)
	
	if type(Data) ~= "table" then
		return Frozen
	end
	local Tbl = {}
	
	for _, entry in Data do
		local ClientHints = if type(entry) == "table" then entry.client_hints else nil
		
		if type(ClientHints) == "table" then
			for _, clientHint in ClientHints do
				if type(clientHint) == "string" then
					Tbl[clientHint] = true
				end
			end
		end
	end
	return if next(Tbl) then table.freeze(Tbl) else Frozen
end

local function subtreeCanCarryHint(Kind): boolean
	-- upvalues: Frozen3 (copy), subtreeCanCarryHint (copy)
	if type(Kind) ~= "table" then
		return false
	end
	for i, value in Kind do
		if i == "client_hints" and type(value) == "table" then
			for _, value1 in value do
				if type(value1) == "string" then
					return true
				end
			end
		elseif i ~= "roblox_component" or type(value) ~= "string" or value == "" then
			if i == "descriptor" then
				local Name = if type(value) == "table" then value.name else nil
				
				if type(Name) == "string" and Frozen3[Name] then
					return true
				end
			elseif type(value) == "table" and subtreeCanCarryHint(value) then
				return true
			end
		else
			return true
		end
	end
	return false
end

local function unwrapOneof(p1)
	local v1 = p1
	while type(v1) == "table" do
		local OneofProp = v1.oneof_prop
		local Value = if type(OneofProp) == "table" then OneofProp.value else nil
		
		if Value == nil then break end
		v1 = Value
	end
	return v1
end

local function _(p2)
	-- upvalues: Frozen3 (copy), Frozen2 (copy), subtreeCanCarryHint (copy)
	local Descriptor = p2.descriptor
	local Name = if type(Descriptor) == "table" then Descriptor.name else nil
	
	return type(Name) == "string" and (if Frozen3[Name] then true else Frozen2[Name] == true and subtreeCanCarryHint(p2.kind))
end

local function readComponentPropNames(Key)
	-- upvalues: Frozen1 (copy), unwrapOneof (copy), Frozen3 (copy), Frozen2 (copy), subtreeCanCarryHint (copy), ProtoVariableMapperModule (copy)
	local Value = Key.kind and Key.kind.value
	local Props = Value and Value.props
	
	if type(Props) ~= "table" then
		return Frozen1
	end
	local List = {}
	
	for i, prop in Props do
		local UnwrapOneofResult = unwrapOneof(prop)
		
		if type(UnwrapOneofResult) == "table" then
			local Descriptor = UnwrapOneofResult.descriptor
			local Name = if type(Descriptor) == "table" then Descriptor.name else nil
			
			if type(Name) == "string" and (if Frozen3[Name] then true else Frozen2[Name] == true and subtreeCanCarryHint(UnwrapOneofResult.kind)) then
				table.insert(List, (ProtoVariableMapperModule.mapPropName(i)))
			end
		end
	end
	if #List == 0 then
		return Frozen1
	else
		table.sort(List)
		
		return table.freeze(List)
	end
end

return {
	stampTraits = function(p2, Key)
		-- upvalues: self (copy), readClientHints (copy), readComponentPropNames (copy)
		local SelfEntry = self[Key]
		
		if SelfEntry == nil then
			SelfEntry = {
				clientHints = readClientHints(Key),
				componentPropNames = readComponentPropNames(Key)
			}
			self[Key] = SelfEntry
		end
		p2.clientHints = SelfEntry.clientHints
		p2.componentPropNames = SelfEntry.componentPropNames
	end
}