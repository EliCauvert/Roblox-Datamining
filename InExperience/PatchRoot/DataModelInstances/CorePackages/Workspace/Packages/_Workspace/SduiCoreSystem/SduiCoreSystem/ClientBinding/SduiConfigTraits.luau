-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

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
local Meta = setmetatable({}, { __mode = "k" })

local function readClientHints(Key)
	-- upvalues: Frozen (copy)
	local Value = Key.kind and Key.kind.value
	local Data = Value and (Value.shared and Value.shared.data)
	
	if type(Data) ~= "table" then
		return Frozen
	end
	local Tbl = {}
	
	for _, Entry in Data do
		local ClientHints = if type(Entry) == "table" then Entry.client_hints else nil
		
		if type(ClientHints) == "table" then
			for _, ClientHint in ClientHints do
				if type(ClientHint) == "string" then
					Tbl[ClientHint] = true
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
	for i, Value in Kind do
		if i == "client_hints" and type(Value) == "table" then
			for _, Value1 in Value do
				if type(Value1) == "string" then
					return true
				end
			end
		elseif i ~= "roblox_component" or type(Value) ~= "string" or Value == "" then
			if i == "descriptor" then
				local Name = if type(Value) == "table" then Value.name else nil
				
				if type(Name) == "string" and Frozen3[Name] then
					return true
				end
			elseif type(Value) == "table" and subtreeCanCarryHint(Value) then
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

local function isComponentPropToFollow(p2) --[[ Line: 115 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Frozen3 (copy), Frozen2 (copy), subtreeCanCarryHint (copy)
	local Descriptor = p2.descriptor
	local Name = if type(Descriptor) == "table" then Descriptor.name else nil
	
	return type(Name) == "string" and (if Frozen3[Name] then true else Frozen2[Name] == true and subtreeCanCarryHint(p2.kind))
end

local function readComponentPropNames(Key)
	-- upvalues: Frozen1 (copy), unwrapOneof (copy), Frozen3 (copy), Frozen2 (copy), subtreeCanCarryHint (copy), ProtoVariableMapperModule (copy), isComponentPropToFollow (copy)
	local Value = Key.kind and Key.kind.value
	local Props = Value and Value.props
	
	if type(Props) ~= "table" then
		return Frozen1
	end
	local List = {}
	
	for i, Prop in Props do
		local UnwrapOneofResult = unwrapOneof(Prop)
		
		if type(UnwrapOneofResult) == "table" then
			if isComponentPropToFollow(UnwrapOneofResult) then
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
		-- upvalues: Meta (copy), readClientHints (copy), readComponentPropNames (copy)
		local Entry = Meta[Key]
		
		if Entry == nil then
			Entry = {
				clientHints = readClientHints(Key),
				componentPropNames = readComponentPropNames(Key)
			}
			Meta[Key] = Entry
		end
		p2.clientHints = Entry.clientHints
		p2.componentPropNames = Entry.componentPropNames
	end
}