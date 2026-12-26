-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 28.4ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.kind ~= nil then
		if self.kind.type == "comparison" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "is_null" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "is_not_null" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "and_condition" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "or_condition" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult6, WriteTagResult2_5, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "is_empty" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult7, WriteTagResult2_6, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "is_not_empty" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult5, WriteTagResult2_4, EncodeResult, buffer.len(EncodeResult))
		elseif self.kind.type == "contains" then
			local EncodeResult = self.kind.value:encode()
			local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult8, WriteTagResult2_7, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy), T (copy)
	local NewModule = Module.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "comparison",
					value = T.ComparisonCondition.decode(Buffer1)
				}
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "is_null",
					value = T.IsNullCondition.decode(Buffer2)
				}
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "is_not_null",
					value = T.IsNotNullCondition.decode(Buffer3)
				}
			elseif Tag == 4 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "and_condition",
					value = T.AndCondition.decode(Buffer4)
				}
			elseif Tag == 5 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "or_condition",
					value = T.OrCondition.decode(Buffer5)
				}
			elseif Tag == 6 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "is_empty",
					value = T.IsEmptyCondition.decode(Buffer6)
				}
			elseif Tag == 7 then
				local Buffer7
				Buffer7, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "is_not_empty",
					value = T.IsNotEmptyCondition.decode(Buffer7)
				}
			elseif Tag == 8 then
				local Buffer8
				Buffer8, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "contains",
					value = T.ContainsCondition.decode(Buffer8)
				}
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module:jsonEncode()
	local T = {}
	
	if self.kind ~= nil then
		if self.kind.type == "comparison" then
			T.comparison = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "is_null" then
			T.isNull = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "is_not_null" then
			T.isNotNull = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "and_condition" then
			T.andCondition = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "or_condition" then
			T.orCondition = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "is_empty" then
			T.isEmpty = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "is_not_empty" then
			T.isNotEmpty = self.kind.value:jsonEncode()
			
			return T
		end
		if self.kind.type == "contains" then
			T.contains = self.kind.value:jsonEncode()
		end
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), T (copy)
	local NewModule = Module.new()
	
	if self.comparison ~= nil then
		NewModule.kind = {
			type = "comparison",
			value = T.ComparisonCondition.jsonDecode(self.comparison)
		}
	end
	if self.is_null ~= nil then
		NewModule.kind = {
			type = "is_null",
			value = T.IsNullCondition.jsonDecode(self.is_null)
		}
	end
	if self.isNull ~= nil then
		NewModule.kind = {
			type = "is_null",
			value = T.IsNullCondition.jsonDecode(self.isNull)
		}
	end
	if self.is_not_null ~= nil then
		NewModule.kind = {
			type = "is_not_null",
			value = T.IsNotNullCondition.jsonDecode(self.is_not_null)
		}
	end
	if self.isNotNull ~= nil then
		NewModule.kind = {
			type = "is_not_null",
			value = T.IsNotNullCondition.jsonDecode(self.isNotNull)
		}
	end
	if self.and_condition ~= nil then
		NewModule.kind = {
			type = "and_condition",
			value = T.AndCondition.jsonDecode(self.and_condition)
		}
	end
	if self.andCondition ~= nil then
		NewModule.kind = {
			type = "and_condition",
			value = T.AndCondition.jsonDecode(self.andCondition)
		}
	end
	if self.or_condition ~= nil then
		NewModule.kind = {
			type = "or_condition",
			value = T.OrCondition.jsonDecode(self.or_condition)
		}
	end
	if self.orCondition ~= nil then
		NewModule.kind = {
			type = "or_condition",
			value = T.OrCondition.jsonDecode(self.orCondition)
		}
	end
	if self.is_empty ~= nil then
		NewModule.kind = {
			type = "is_empty",
			value = T.IsEmptyCondition.jsonDecode(self.is_empty)
		}
	end
	if self.isEmpty ~= nil then
		NewModule.kind = {
			type = "is_empty",
			value = T.IsEmptyCondition.jsonDecode(self.isEmpty)
		}
	end
	if self.is_not_empty ~= nil then
		NewModule.kind = {
			type = "is_not_empty",
			value = T.IsNotEmptyCondition.jsonDecode(self.is_not_empty)
		}
	end
	if self.isNotEmpty ~= nil then
		NewModule.kind = {
			type = "is_not_empty",
			value = T.IsNotEmptyCondition.jsonDecode(self.isNotEmpty)
		}
	end
	if self.contains ~= nil then
		NewModule.kind = {
			type = "contains",
			value = T.ContainsCondition.jsonDecode(self.contains)
		}
	end
	return NewModule
end

Module.descriptor = {
	name = "PropCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.PropCondition"
}
T.PropCondition = Module
TypeRegistryModule.default:register(T.PropCondition)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: T (copy), Module1 (copy)
	return (setmetatable({
		field = if p1 == nil or p1.field == nil then "" else p1.field,
		op = if p1 == nil or p1.op == nil then assert(T.ComparisonCondition_Op.fromNumber(0), "Enum has no 0 default") else p1.op,
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy), T (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field ~= nil and self.field ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field)
	end
	if self.op ~= nil and (self.op ~= nil and self.op ~= 0 or self.op ~= T.ComparisonCondition_Op.fromNumber(0)) then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, T.ComparisonCondition_Op.toNumber(self.op))
	end
	if self.kind ~= nil then
		if self.kind.type == "string_value" then
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.kind.value)
		elseif self.kind.type == "bool_value" then
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, if self.kind.value then 1 else 0)
		elseif self.kind.type == "int32_value" then
			local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult5, WriteTagResult2_4, self.kind.value)
		elseif self.kind.type == "int64_value" then
			local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult6, WriteTagResult2_5, self.kind.value)
		elseif self.kind.type == "float_value" then
			local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.i32)
			Buf, Count = ProtoModule.writeFloat(WriteTagResult8, WriteTagResult2_7, self.kind.value)
		elseif self.kind.type == "double_value" then
			local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.i64)
			Buf, Count = ProtoModule.writeDouble(WriteTagResult7, WriteTagResult2_6, self.kind.value)
		elseif self.kind.type == "binding_path_value" then
			local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult9, WriteTagResult2_8, self.kind.value)
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module1.decode(Buf)
	-- upvalues: Module1 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module1.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 2 then
				local VarIntI32
				VarIntI32, A = ProtoModule.readVarIntI32(Buf, A)
				NewModule.op = T.ComparisonCondition_Op.fromNumber(VarIntI32) or VarIntI32
			elseif Tag == 4 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.kind = { type = "bool_value", value = VarInt ~= 0 }
			elseif Tag == 5 then
				local VarIntI32_1
				VarIntI32_1, A = ProtoModule.readVarIntI32(Buf, A)
				NewModule.kind = { type = "int32_value", value = VarIntI32_1 }
			elseif Tag == 6 then
				local VarIntI64
				VarIntI64, A = ProtoModule.readVarIntI64(Buf, A)
				NewModule.kind = { type = "int64_value", value = VarIntI64 }
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field = buffer.tostring(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = { type = "string_value", value = buffer.tostring(Buffer2) }
			elseif Tag == 9 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "binding_path_value",
					value = buffer.tostring(Buffer3)
				}
			else
				local VarInt1, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt1
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			if Tag == 7 then
				local Float
				Float, A = ProtoModule.readFloat(Buf, A)
				NewModule.kind = { type = "float_value", value = Float }
			else
				local _
				_, A = ProtoModule.readFixed32(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			if Tag == 8 then
				local Double
				Double, A = ProtoModule.readDouble(Buf, A)
				NewModule.kind = { type = "double_value", value = Double }
			else
				local _
				_, A = ProtoModule.readFixed64(Buf, A)
			end
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module1:jsonEncode()
	-- upvalues: T (copy), ProtoModule (copy)
	local T1 = {}
	
	if self.field ~= nil and self.field ~= "" then
		T1.field = self.field
	end
	if self.op ~= nil and (self.op ~= nil and self.op ~= 0 or self.op ~= T.ComparisonCondition_Op.fromNumber(0)) then
		T1.op = if typeof(self.op) == "number" then self.op else T.ComparisonCondition_Op.toNumber(self.op)
	end
	if self.kind ~= nil then
		if self.kind.type == "string_value" then
			T1.stringValue = self.kind.value
			
			return T1
		end
		if self.kind.type == "bool_value" then
			T1.boolValue = self.kind.value
			
			return T1
		end
		if self.kind.type == "int32_value" then
			T1.int32Value = self.kind.value
			
			return T1
		end
		if self.kind.type == "int64_value" then
			T1.int64Value = self.kind.value
			
			return T1
		end
		if self.kind.type == "float_value" then
			T1.floatValue = ProtoModule.json.serializeNumber(self.kind.value)
			
			return T1
		end
		if self.kind.type == "double_value" then
			T1.doubleValue = ProtoModule.json.serializeNumber(self.kind.value)
			
			return T1
		end
		if self.kind.type == "binding_path_value" then
			T1.bindingPathValue = self.kind.value
		end
	end
	return T1
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy), T (copy), ProtoModule (copy)
	local NewModule = Module1.new()
	
	if self.field ~= nil then
		NewModule.field = self.field
	end
	if self.op ~= nil then
		NewModule.op = (if typeof(self.op) == "number" then T.ComparisonCondition_Op.fromNumber(self.op) else T.ComparisonCondition_Op.fromName(self.op)) or self.op
	end
	if self.string_value ~= nil then
		NewModule.kind = { type = "string_value", value = self.string_value }
	end
	if self.stringValue ~= nil then
		NewModule.kind = { type = "string_value", value = self.stringValue }
	end
	if self.bool_value ~= nil then
		NewModule.kind = { type = "bool_value", value = self.bool_value }
	end
	if self.boolValue ~= nil then
		NewModule.kind = { type = "bool_value", value = self.boolValue }
	end
	if self.int32_value ~= nil then
		NewModule.kind = { type = "int32_value", value = self.int32_value }
	end
	if self.int32Value ~= nil then
		NewModule.kind = { type = "int32_value", value = self.int32Value }
	end
	if self.int64_value ~= nil then
		NewModule.kind = { type = "int64_value", value = self.int64_value }
	end
	if self.int64Value ~= nil then
		NewModule.kind = { type = "int64_value", value = self.int64Value }
	end
	if self.float_value ~= nil then
		NewModule.kind = {
			type = "float_value",
			value = ProtoModule.json.deserializeNumber(self.float_value)
		}
	end
	if self.floatValue ~= nil then
		NewModule.kind = {
			type = "float_value",
			value = ProtoModule.json.deserializeNumber(self.floatValue)
		}
	end
	if self.double_value ~= nil then
		NewModule.kind = {
			type = "double_value",
			value = ProtoModule.json.deserializeNumber(self.double_value)
		}
	end
	if self.doubleValue ~= nil then
		NewModule.kind = {
			type = "double_value",
			value = ProtoModule.json.deserializeNumber(self.doubleValue)
		}
	end
	if self.binding_path_value ~= nil then
		NewModule.kind = {
			type = "binding_path_value",
			value = self.binding_path_value
		}
	end
	if self.bindingPathValue ~= nil then
		NewModule.kind = {
			type = "binding_path_value",
			value = self.bindingPathValue
		}
	end
	return NewModule
end

Module1.descriptor = {
	name = "ComparisonCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.ComparisonCondition"
}
T.ComparisonCondition = Module1
TypeRegistryModule.default:register(T.ComparisonCondition)
T.ComparisonCondition_Op = {
	fromNumber = function(p1)
		return if p1 == 0 then "OP_INVALID" elseif p1 == 1 then "OP_LT" elseif p1 == 2 then "OP_LTE" elseif p1 == 3 then "OP_GT" elseif p1 == 4 then "OP_GTE" elseif p1 == 5 then "OP_E" elseif p1 == 6 then "OP_NE" else nil
	end,
	toNumber = function(p1)
		return if p1 == "OP_INVALID" then 0 elseif p1 == "OP_LT" then 1 elseif p1 == "OP_LTE" then 2 elseif p1 == "OP_GT" then 3 elseif p1 == "OP_GTE" then 4 elseif p1 == "OP_E" then 5 elseif p1 == "OP_NE" then 6 else p1
	end,
	fromName = function(p1)
		return if p1 == "OP_INVALID" then "OP_INVALID" elseif p1 == "OP_LT" then "OP_LT" elseif p1 == "OP_LTE" then "OP_LTE" elseif p1 == "OP_GT" then "OP_GT" elseif p1 == "OP_GTE" then "OP_GTE" elseif p1 == "OP_E" then "OP_E" elseif p1 == "OP_NE" then "OP_NE" else nil
	end
}
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		field = if p1 == nil or p1.field == nil then "" else p1.field
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field ~= nil and self.field ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module2.decode(Buf)
	-- upvalues: Module2 (copy), ProtoModule (copy)
	local NewModule = Module2.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field = buffer.tostring(Buffer1)
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module2:jsonEncode()
	local T = {}
	
	if self.field ~= nil and self.field ~= "" then
		T.field = self.field
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy)
	local NewModule = Module2.new()
	
	if self.field ~= nil then
		NewModule.field = self.field
	end
	return NewModule
end

Module2.descriptor = {
	name = "IsNullCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.IsNullCondition"
}
T.IsNullCondition = Module2
TypeRegistryModule.default:register(T.IsNullCondition)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		field = if p1 == nil or p1.field == nil then "" else p1.field
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field ~= nil and self.field ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module3.decode(Buf)
	-- upvalues: Module3 (copy), ProtoModule (copy)
	local NewModule = Module3.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field = buffer.tostring(Buffer1)
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module3:jsonEncode()
	local T = {}
	
	if self.field ~= nil and self.field ~= "" then
		T.field = self.field
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy)
	local NewModule = Module3.new()
	
	if self.field ~= nil then
		NewModule.field = self.field
	end
	return NewModule
end

Module3.descriptor = {
	name = "IsNotNullCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.IsNotNullCondition"
}
T.IsNotNullCondition = Module3
TypeRegistryModule.default:register(T.IsNotNullCondition)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		field = if p1 == nil or p1.field == nil then "" else p1.field
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field ~= nil and self.field ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module4.decode(Buf)
	-- upvalues: Module4 (copy), ProtoModule (copy)
	local NewModule = Module4.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field = buffer.tostring(Buffer1)
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module4:jsonEncode()
	local T = {}
	
	if self.field ~= nil and self.field ~= "" then
		T.field = self.field
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy)
	local NewModule = Module4.new()
	
	if self.field ~= nil then
		NewModule.field = self.field
	end
	return NewModule
end

Module4.descriptor = {
	name = "IsEmptyCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.IsEmptyCondition"
}
T.IsEmptyCondition = Module4
TypeRegistryModule.default:register(T.IsEmptyCondition)
local Module5 = {}
Module5.__index = Module5

function Module5.new(p1)
	-- upvalues: Module5 (copy)
	return (setmetatable({
		field = if p1 == nil or p1.field == nil then "" else p1.field
	}, Module5))
end

function Module5:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field ~= nil and self.field ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module5.decode(Buf)
	-- upvalues: Module5 (copy), ProtoModule (copy)
	local NewModule = Module5.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field = buffer.tostring(Buffer1)
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module5:jsonEncode()
	local T = {}
	
	if self.field ~= nil and self.field ~= "" then
		T.field = self.field
	end
	return T
end

function Module5:jsonDecode()
	-- upvalues: Module5 (copy)
	local NewModule = Module5.new()
	
	if self.field ~= nil then
		NewModule.field = self.field
	end
	return NewModule
end

Module5.descriptor = {
	name = "IsNotEmptyCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.IsNotEmptyCondition"
}
T.IsNotEmptyCondition = Module5
TypeRegistryModule.default:register(T.IsNotEmptyCondition)
local Module6 = {}
Module6.__index = Module6

function Module6.new(p1)
	-- upvalues: Module6 (copy)
	return (setmetatable({
		field = if p1 == nil or p1.field == nil then "" else p1.field,
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module6))
end

function Module6:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field ~= nil and self.field ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field)
	end
	if self.kind ~= nil then
		if self.kind.type == "string_value" then
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.kind.value)
		elseif self.kind.type == "binding_path_value" then
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.kind.value)
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module6.decode(Buf)
	-- upvalues: Module6 (copy), ProtoModule (copy)
	local NewModule = Module6.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = { type = "string_value", value = buffer.tostring(Buffer2) }
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.kind = {
					type = "binding_path_value",
					value = buffer.tostring(Buffer3)
				}
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module6:jsonEncode()
	local T = {}
	
	if self.field ~= nil and self.field ~= "" then
		T.field = self.field
	end
	if self.kind ~= nil then
		if self.kind.type == "string_value" then
			T.stringValue = self.kind.value
			
			return T
		end
		if self.kind.type == "binding_path_value" then
			T.bindingPathValue = self.kind.value
		end
	end
	return T
end

function Module6:jsonDecode()
	-- upvalues: Module6 (copy)
	local NewModule = Module6.new()
	
	if self.field ~= nil then
		NewModule.field = self.field
	end
	if self.string_value ~= nil then
		NewModule.kind = { type = "string_value", value = self.string_value }
	end
	if self.stringValue ~= nil then
		NewModule.kind = { type = "string_value", value = self.stringValue }
	end
	if self.binding_path_value ~= nil then
		NewModule.kind = {
			type = "binding_path_value",
			value = self.binding_path_value
		}
	end
	if self.bindingPathValue ~= nil then
		NewModule.kind = {
			type = "binding_path_value",
			value = self.bindingPathValue
		}
	end
	return NewModule
end

Module6.descriptor = {
	name = "ContainsCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.ContainsCondition"
}
T.ContainsCondition = Module6
TypeRegistryModule.default:register(T.ContainsCondition)
local Module7 = {}
Module7.__index = Module7

function Module7.new(p1)
	-- upvalues: Module7 (copy)
	return (setmetatable({
		conditions = if p1 == nil or p1.conditions == nil then {} else p1.conditions
	}, Module7))
end

function Module7:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.conditions ~= nil and #self.conditions > 0 then
		for _, Condition in self.conditions do
			local EncodeResult = Condition:encode()
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module7.decode(Buf)
	-- upvalues: Module7 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module7.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.conditions, T.PropCondition.decode(Buffer1))
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module7:jsonEncode()
	local T = {}
	
	if self.conditions ~= nil and #self.conditions > 0 then
		local Conditions = {}
		
		for _, Condition in self.conditions do
			table.insert(Conditions, Condition:jsonEncode())
		end
		T.conditions = Conditions
	end
	return T
end

function Module7:jsonDecode()
	-- upvalues: Module7 (copy), T (copy)
	local NewModule = Module7.new()
	
	if self.conditions ~= nil then
		local Conditions = {}
		
		for _, Condition in self.conditions do
			table.insert(Conditions, T.PropCondition.jsonDecode(Condition))
		end
		NewModule.conditions = Conditions
	end
	return NewModule
end

Module7.descriptor = {
	name = "AndCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.AndCondition"
}
T.AndCondition = Module7
TypeRegistryModule.default:register(T.AndCondition)
local Module8 = {}
Module8.__index = Module8

function Module8.new(p1)
	-- upvalues: Module8 (copy)
	return (setmetatable({
		conditions = if p1 == nil or p1.conditions == nil then {} else p1.conditions
	}, Module8))
end

function Module8:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.conditions ~= nil and #self.conditions > 0 then
		for _, Condition in self.conditions do
			local EncodeResult = Condition:encode()
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module8.decode(Buf)
	-- upvalues: Module8 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module8.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.conditions, T.PropCondition.decode(Buffer1))
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module8:jsonEncode()
	local T = {}
	
	if self.conditions ~= nil and #self.conditions > 0 then
		local Conditions = {}
		
		for _, Condition in self.conditions do
			table.insert(Conditions, Condition:jsonEncode())
		end
		T.conditions = Conditions
	end
	return T
end

function Module8:jsonDecode()
	-- upvalues: Module8 (copy), T (copy)
	local NewModule = Module8.new()
	
	if self.conditions ~= nil then
		local Conditions = {}
		
		for _, Condition in self.conditions do
			table.insert(Conditions, T.PropCondition.jsonDecode(Condition))
		end
		NewModule.conditions = Conditions
	end
	return NewModule
end

Module8.descriptor = {
	name = "OrCondition",
	fullName = "roblox.apppageplatform.shared.v1beta1.OrCondition"
}
T.OrCondition = Module8
TypeRegistryModule.default:register(T.OrCondition)

return {
	PropCondition = T.PropCondition,
	ComparisonCondition = T.ComparisonCondition,
	ComparisonCondition_Op = T.ComparisonCondition_Op,
	IsNullCondition = T.IsNullCondition,
	IsNotNullCondition = T.IsNotNullCondition,
	IsEmptyCondition = T.IsEmptyCondition,
	IsNotEmptyCondition = T.IsNotEmptyCondition,
	ContainsCondition = T.ContainsCondition,
	AndCondition = T.AndCondition,
	OrCondition = T.OrCondition
}