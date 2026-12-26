-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 31.9ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		form_definition = if p1 == nil or p1.form_definition == nil then nil else p1.form_definition,
		viewer_response = if p1 == nil or p1.viewer_response == nil then nil else p1.viewer_response,
		results = if p1 == nil or p1.results == nil then nil else p1.results,
		is_editable = if p1 == nil or p1.is_editable == nil then nil else p1.is_editable,
		disabled_message = if p1 == nil or p1.disabled_message == nil then nil else p1.disabled_message
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.form_definition ~= nil then
		local EncodeResult = self.form_definition:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.viewer_response ~= nil then
		local EncodeResult = self.viewer_response:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	if self.results ~= nil then
		local EncodeResult = self.results:encode()
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.is_editable ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, if self.is_editable then 1 else 0)
	end
	if self.disabled_message ~= nil then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.disabled_message)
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
			if Tag == 4 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_editable = VarInt ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.form_definition = T.CustomFormDefinitionData.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.viewer_response = T.CustomFormResponseData.decode(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.results = T.CustomFormResultsData.decode(Buffer3)
			elseif Tag == 5 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.disabled_message = buffer.tostring(Buffer4)
			else
				local VarInt1, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt1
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
	
	if self.form_definition ~= nil then
		T.formDefinition = self.form_definition:jsonEncode()
	end
	if self.viewer_response ~= nil then
		T.viewerResponse = self.viewer_response:jsonEncode()
	end
	if self.results ~= nil then
		T.results = self.results:jsonEncode()
	end
	if self.is_editable ~= nil then
		T.isEditable = self.is_editable
	end
	if self.disabled_message ~= nil then
		T.disabledMessage = self.disabled_message
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), T (copy)
	local NewModule = Module.new()
	
	if self.form_definition ~= nil then
		NewModule.form_definition = T.CustomFormDefinitionData.jsonDecode(self.form_definition)
	end
	if self.formDefinition ~= nil then
		NewModule.form_definition = T.CustomFormDefinitionData.jsonDecode(self.formDefinition)
	end
	if self.viewer_response ~= nil then
		NewModule.viewer_response = T.CustomFormResponseData.jsonDecode(self.viewer_response)
	end
	if self.viewerResponse ~= nil then
		NewModule.viewer_response = T.CustomFormResponseData.jsonDecode(self.viewerResponse)
	end
	if self.results ~= nil then
		NewModule.results = T.CustomFormResultsData.jsonDecode(self.results)
	end
	if self.is_editable ~= nil then
		NewModule.is_editable = self.is_editable
	end
	if self.isEditable ~= nil then
		NewModule.is_editable = self.isEditable
	end
	if self.disabled_message ~= nil then
		NewModule.disabled_message = self.disabled_message
	end
	if self.disabledMessage ~= nil then
		NewModule.disabled_message = self.disabledMessage
	end
	return NewModule
end

Module.descriptor = {
	name = "CustomFormData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormData"
}
T.CustomFormData = Module
TypeRegistryModule.default:register(T.CustomFormData)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		form_id = if p1 == nil or p1.form_id == nil then "" else p1.form_id,
		title = if p1 == nil or p1.title == nil then nil else p1.title,
		description = if p1 == nil or p1.description == nil then nil else p1.description,
		sections = if p1 == nil or p1.sections == nil then {} else p1.sections
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.form_id ~= nil and self.form_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.form_id)
	end
	if self.title ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.title)
	end
	if self.description ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.description)
	end
	if self.sections ~= nil and #self.sections > 0 then
		for _, Section in self.sections do
			local EncodeResult = Section:encode()
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, EncodeResult, buffer.len(EncodeResult))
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
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.form_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.title = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer3)
			elseif Tag == 4 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.sections, T.CustomFormSectionData.decode(Buffer4))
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

function Module1:jsonEncode()
	local T = {}
	
	if self.form_id ~= nil and self.form_id ~= "" then
		T.formId = self.form_id
	end
	if self.title ~= nil then
		T.title = self.title
	end
	if self.description ~= nil then
		T.description = self.description
	end
	if self.sections ~= nil and #self.sections > 0 then
		local Sections = {}
		
		for _, Section in self.sections do
			table.insert(Sections, Section:jsonEncode())
		end
		T.sections = Sections
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy), T (copy)
	local NewModule = Module1.new()
	
	if self.form_id ~= nil then
		NewModule.form_id = self.form_id
	end
	if self.formId ~= nil then
		NewModule.form_id = self.formId
	end
	if self.title ~= nil then
		NewModule.title = self.title
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.sections ~= nil then
		local Sections = {}
		
		for _, Section in self.sections do
			table.insert(Sections, T.CustomFormSectionData.jsonDecode(Section))
		end
		NewModule.sections = Sections
	end
	return NewModule
end

Module1.descriptor = {
	name = "CustomFormDefinitionData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormDefinitionData"
}
T.CustomFormDefinitionData = Module1
TypeRegistryModule.default:register(T.CustomFormDefinitionData)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then "" else p1.id,
		header = if p1 == nil or p1.header == nil then nil else p1.header,
		fields = if p1 == nil or p1.fields == nil then {} else p1.fields
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.id ~= nil and self.id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.id)
	end
	if self.header ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.header)
	end
	if self.fields ~= nil and #self.fields > 0 then
		for _, Field in self.fields do
			local EncodeResult = Field:encode()
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module2.decode(Buf)
	-- upvalues: Module2 (copy), ProtoModule (copy), T (copy)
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
				NewModule.id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.header = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.fields, T.CustomFormFieldData.decode(Buffer3))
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
	
	if self.id ~= nil and self.id ~= "" then
		T.id = self.id
	end
	if self.header ~= nil then
		T.header = self.header
	end
	if self.fields ~= nil and #self.fields > 0 then
		local Fields = {}
		
		for _, Field in self.fields do
			table.insert(Fields, Field:jsonEncode())
		end
		T.fields = Fields
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy), T (copy)
	local NewModule = Module2.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.header ~= nil then
		NewModule.header = self.header
	end
	if self.fields ~= nil then
		local Fields = {}
		
		for _, Field in self.fields do
			table.insert(Fields, T.CustomFormFieldData.jsonDecode(Field))
		end
		NewModule.fields = Fields
	end
	return NewModule
end

Module2.descriptor = {
	name = "CustomFormSectionData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormSectionData"
}
T.CustomFormSectionData = Module2
TypeRegistryModule.default:register(T.CustomFormSectionData)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: T (copy), Module3 (copy)
	return (setmetatable({
		field_id = if p1 == nil or p1.field_id == nil then "" else p1.field_id,
		field_type = if p1 == nil or p1.field_type == nil then assert(T.CustomFormFieldType.fromNumber(0), "Enum has no 0 default") else p1.field_type,
		label = if p1 == nil or p1.label == nil then nil else p1.label,
		options = if p1 == nil or p1.options == nil then {} else p1.options
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy), T (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field_id ~= nil and self.field_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field_id)
	end
	if self.field_type ~= nil and (self.field_type ~= nil and self.field_type ~= 0 or self.field_type ~= T.CustomFormFieldType.fromNumber(0)) then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, T.CustomFormFieldType.toNumber(self.field_type))
	end
	if self.label ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.label)
	end
	if self.options ~= nil and #self.options > 0 then
		for _, Option in self.options do
			local EncodeResult = Option:encode()
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module3.decode(Buf)
	-- upvalues: Module3 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module3.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 2 then
				local VarIntI32
				VarIntI32, A = ProtoModule.readVarIntI32(Buf, A)
				NewModule.field_type = T.CustomFormFieldType.fromNumber(VarIntI32) or VarIntI32
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.field_id = buffer.tostring(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.label = buffer.tostring(Buffer2)
			elseif Tag == 4 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.options, T.CustomFormOptionData.decode(Buffer3))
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
	-- upvalues: T (copy)
	local T1 = {}
	
	if self.field_id ~= nil and self.field_id ~= "" then
		T1.fieldId = self.field_id
	end
	if self.field_type ~= nil and (self.field_type ~= nil and self.field_type ~= 0 or self.field_type ~= T.CustomFormFieldType.fromNumber(0)) then
		T1.fieldType = if typeof(self.field_type) == "number" then self.field_type else T.CustomFormFieldType.toNumber(self.field_type)
	end
	if self.label ~= nil then
		T1.label = self.label
	end
	if self.options ~= nil and #self.options > 0 then
		local Options = {}
		
		for _, Option in self.options do
			table.insert(Options, Option:jsonEncode())
		end
		T1.options = Options
	end
	return T1
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy), T (copy)
	local NewModule = Module3.new()
	
	if self.field_id ~= nil then
		NewModule.field_id = self.field_id
	end
	if self.fieldId ~= nil then
		NewModule.field_id = self.fieldId
	end
	if self.field_type ~= nil then
		NewModule.field_type = (if typeof(self.field_type) == "number" then T.CustomFormFieldType.fromNumber(self.field_type) else T.CustomFormFieldType.fromName(self.field_type)) or self.field_type
	end
	if self.fieldType ~= nil then
		NewModule.field_type = (if typeof(self.fieldType) == "number" then T.CustomFormFieldType.fromNumber(self.fieldType) else T.CustomFormFieldType.fromName(self.fieldType)) or self.fieldType
	end
	if self.label ~= nil then
		NewModule.label = self.label
	end
	if self.options ~= nil then
		local Options = {}
		
		for _, Option in self.options do
			table.insert(Options, T.CustomFormOptionData.jsonDecode(Option))
		end
		NewModule.options = Options
	end
	return NewModule
end

Module3.descriptor = {
	name = "CustomFormFieldData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormFieldData"
}
T.CustomFormFieldData = Module3
TypeRegistryModule.default:register(T.CustomFormFieldData)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		option_id = if p1 == nil or p1.option_id == nil then "" else p1.option_id,
		label = if p1 == nil or p1.label == nil then "" else p1.label
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.option_id ~= nil and self.option_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.option_id)
	end
	if self.label ~= nil and self.label ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.label)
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
				NewModule.option_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.label = buffer.tostring(Buffer2)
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
	
	if self.option_id ~= nil and self.option_id ~= "" then
		T.optionId = self.option_id
	end
	if self.label ~= nil and self.label ~= "" then
		T.label = self.label
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy)
	local NewModule = Module4.new()
	
	if self.option_id ~= nil then
		NewModule.option_id = self.option_id
	end
	if self.optionId ~= nil then
		NewModule.option_id = self.optionId
	end
	if self.label ~= nil then
		NewModule.label = self.label
	end
	return NewModule
end

Module4.descriptor = {
	name = "CustomFormOptionData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormOptionData"
}
T.CustomFormOptionData = Module4
TypeRegistryModule.default:register(T.CustomFormOptionData)
local Module5 = {}
Module5.__index = Module5

function Module5.new(p1)
	-- upvalues: Module5 (copy)
	return (setmetatable({
		answers = if p1 == nil or p1.answers == nil then {} else p1.answers
	}, Module5))
end

function Module5:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.answers ~= nil and #self.answers > 0 then
		for _, Answer in self.answers do
			local EncodeResult = Answer:encode()
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module5.decode(Buf)
	-- upvalues: Module5 (copy), ProtoModule (copy), T (copy)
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
				table.insert(NewModule.answers, T.CustomFormAnswerData.decode(Buffer1))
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
	
	if self.answers ~= nil and #self.answers > 0 then
		local Answers = {}
		
		for _, Answer in self.answers do
			table.insert(Answers, Answer:jsonEncode())
		end
		T.answers = Answers
	end
	return T
end

function Module5:jsonDecode()
	-- upvalues: Module5 (copy), T (copy)
	local NewModule = Module5.new()
	
	if self.answers ~= nil then
		local Answers = {}
		
		for _, Answer in self.answers do
			table.insert(Answers, T.CustomFormAnswerData.jsonDecode(Answer))
		end
		NewModule.answers = Answers
	end
	return NewModule
end

Module5.descriptor = {
	name = "CustomFormResponseData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormResponseData"
}
T.CustomFormResponseData = Module5
TypeRegistryModule.default:register(T.CustomFormResponseData)
local Module6 = {}
Module6.__index = Module6

function Module6.new(p1)
	-- upvalues: Module6 (copy)
	return (setmetatable({
		field_id = if p1 == nil or p1.field_id == nil then "" else p1.field_id,
		option_ids = if p1 == nil or p1.option_ids == nil then {} else p1.option_ids
	}, Module6))
end

function Module6:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field_id ~= nil and self.field_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field_id)
	end
	if self.option_ids ~= nil and #self.option_ids > 0 then
		for _, OptionId in self.option_ids do
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, OptionId)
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
				NewModule.field_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.option_ids, buffer.tostring(Buffer2))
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
	
	if self.field_id ~= nil and self.field_id ~= "" then
		T.fieldId = self.field_id
	end
	if self.option_ids ~= nil and #self.option_ids > 0 then
		local OptionIds = {}
		
		for _, OptionId in self.option_ids do
			table.insert(OptionIds, OptionId)
		end
		T.optionIds = OptionIds
	end
	return T
end

function Module6:jsonDecode()
	-- upvalues: Module6 (copy)
	local NewModule = Module6.new()
	
	if self.field_id ~= nil then
		NewModule.field_id = self.field_id
	end
	if self.fieldId ~= nil then
		NewModule.field_id = self.fieldId
	end
	if self.option_ids ~= nil then
		local Option_ids = {}
		
		for _, OptionId in self.option_ids do
			table.insert(Option_ids, OptionId)
		end
		NewModule.option_ids = Option_ids
	end
	if self.optionIds ~= nil then
		local Option_ids = {}
		
		for _, OptionId1 in self.optionIds do
			table.insert(Option_ids, OptionId1)
		end
		NewModule.option_ids = Option_ids
	end
	return NewModule
end

Module6.descriptor = {
	name = "CustomFormAnswerData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormAnswerData"
}
T.CustomFormAnswerData = Module6
TypeRegistryModule.default:register(T.CustomFormAnswerData)
local Module7 = {}
Module7.__index = Module7

function Module7.new(p1)
	-- upvalues: Module7 (copy)
	return (setmetatable({
		total_responses = if p1 == nil or p1.total_responses == nil then 0 else p1.total_responses,
		field_results = if p1 == nil or p1.field_results == nil then {} else p1.field_results
	}, Module7))
end

function Module7:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.total_responses ~= nil and self.total_responses ~= 0 then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, self.total_responses)
	end
	if self.field_results ~= nil and #self.field_results > 0 then
		for _, FieldResult in self.field_results do
			local EncodeResult = FieldResult:encode()
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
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
			if Tag == 1 then
				NewModule.total_responses, A = ProtoModule.readVarIntI64(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.field_results, T.CustomFormFieldResultData.decode(Buffer1))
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
	
	if self.total_responses ~= nil and self.total_responses ~= 0 then
		T.totalResponses = self.total_responses
	end
	if self.field_results ~= nil and #self.field_results > 0 then
		local FieldResults = {}
		
		for _, FieldResult in self.field_results do
			table.insert(FieldResults, FieldResult:jsonEncode())
		end
		T.fieldResults = FieldResults
	end
	return T
end

function Module7:jsonDecode()
	-- upvalues: Module7 (copy), T (copy)
	local NewModule = Module7.new()
	
	if self.total_responses ~= nil then
		NewModule.total_responses = self.total_responses
	end
	if self.totalResponses ~= nil then
		NewModule.total_responses = self.totalResponses
	end
	if self.field_results ~= nil then
		local Field_results = {}
		
		for _, FieldResult in self.field_results do
			table.insert(Field_results, T.CustomFormFieldResultData.jsonDecode(FieldResult))
		end
		NewModule.field_results = Field_results
	end
	if self.fieldResults ~= nil then
		local Field_results = {}
		
		for _, FieldResult1 in self.fieldResults do
			table.insert(Field_results, T.CustomFormFieldResultData.jsonDecode(FieldResult1))
		end
		NewModule.field_results = Field_results
	end
	return NewModule
end

Module7.descriptor = {
	name = "CustomFormResultsData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormResultsData"
}
T.CustomFormResultsData = Module7
TypeRegistryModule.default:register(T.CustomFormResultsData)
local Module8 = {}
Module8.__index = Module8

function Module8.new(p1)
	-- upvalues: Module8 (copy)
	return (setmetatable({
		field_id = if p1 == nil or p1.field_id == nil then "" else p1.field_id,
		option_results = if p1 == nil or p1.option_results == nil then {} else p1.option_results
	}, Module8))
end

function Module8:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.field_id ~= nil and self.field_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.field_id)
	end
	if self.option_results ~= nil and #self.option_results > 0 then
		for _, OptionResult in self.option_results do
			local EncodeResult = OptionResult:encode()
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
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
				NewModule.field_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.option_results, T.CustomFormOptionResultData.decode(Buffer2))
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
	
	if self.field_id ~= nil and self.field_id ~= "" then
		T.fieldId = self.field_id
	end
	if self.option_results ~= nil and #self.option_results > 0 then
		local OptionResults = {}
		
		for _, OptionResult in self.option_results do
			table.insert(OptionResults, OptionResult:jsonEncode())
		end
		T.optionResults = OptionResults
	end
	return T
end

function Module8:jsonDecode()
	-- upvalues: Module8 (copy), T (copy)
	local NewModule = Module8.new()
	
	if self.field_id ~= nil then
		NewModule.field_id = self.field_id
	end
	if self.fieldId ~= nil then
		NewModule.field_id = self.fieldId
	end
	if self.option_results ~= nil then
		local Option_results = {}
		
		for _, OptionResult in self.option_results do
			table.insert(Option_results, T.CustomFormOptionResultData.jsonDecode(OptionResult))
		end
		NewModule.option_results = Option_results
	end
	if self.optionResults ~= nil then
		local Option_results = {}
		
		for _, OptionResult1 in self.optionResults do
			table.insert(Option_results, T.CustomFormOptionResultData.jsonDecode(OptionResult1))
		end
		NewModule.option_results = Option_results
	end
	return NewModule
end

Module8.descriptor = {
	name = "CustomFormFieldResultData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormFieldResultData"
}
T.CustomFormFieldResultData = Module8
TypeRegistryModule.default:register(T.CustomFormFieldResultData)
local Module9 = {}
Module9.__index = Module9

function Module9.new(p1)
	-- upvalues: Module9 (copy)
	return (setmetatable({
		option_id = if p1 == nil or p1.option_id == nil then "" else p1.option_id,
		vote_count = if p1 == nil or p1.vote_count == nil then 0 else p1.vote_count,
		percentage = if p1 == nil or p1.percentage == nil then 0 else p1.percentage
	}, Module9))
end

function Module9:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.option_id ~= nil and self.option_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.option_id)
	end
	if self.vote_count ~= nil and self.vote_count ~= 0 then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, self.vote_count)
	end
	if self.percentage ~= nil and self.percentage ~= 0 then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult3, WriteTagResult2_2, self.percentage)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module9.decode(Buf)
	-- upvalues: Module9 (copy), ProtoModule (copy)
	local NewModule = Module9.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 2 then
				NewModule.vote_count, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 3 then
				NewModule.percentage, A = ProtoModule.readVarIntI32(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.option_id = buffer.tostring(Buffer1)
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

function Module9:jsonEncode()
	local T = {}
	
	if self.option_id ~= nil and self.option_id ~= "" then
		T.optionId = self.option_id
	end
	if self.vote_count ~= nil and self.vote_count ~= 0 then
		T.voteCount = self.vote_count
	end
	if self.percentage ~= nil and self.percentage ~= 0 then
		T.percentage = self.percentage
	end
	return T
end

function Module9:jsonDecode()
	-- upvalues: Module9 (copy)
	local NewModule = Module9.new()
	
	if self.option_id ~= nil then
		NewModule.option_id = self.option_id
	end
	if self.optionId ~= nil then
		NewModule.option_id = self.optionId
	end
	if self.vote_count ~= nil then
		NewModule.vote_count = self.vote_count
	end
	if self.voteCount ~= nil then
		NewModule.vote_count = self.voteCount
	end
	if self.percentage ~= nil then
		NewModule.percentage = self.percentage
	end
	return NewModule
end

Module9.descriptor = {
	name = "CustomFormOptionResultData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormOptionResultData"
}
T.CustomFormOptionResultData = Module9
TypeRegistryModule.default:register(T.CustomFormOptionResultData)
T.CustomFormFieldType = {
	fromNumber = function(p1)
		return if p1 == 0 then "CUSTOM_FORM_FIELD_TYPE_INVALID" elseif p1 == 1 then "CUSTOM_FORM_FIELD_TYPE_RADIO" elseif p1 == 2 then "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" else nil
	end,
	toNumber = function(p1)
		return if p1 == "CUSTOM_FORM_FIELD_TYPE_INVALID" then 0 elseif p1 == "CUSTOM_FORM_FIELD_TYPE_RADIO" then 1 elseif p1 == "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then 2 else p1
	end,
	fromName = function(p1)
		return if p1 == "CUSTOM_FORM_FIELD_TYPE_INVALID" then "CUSTOM_FORM_FIELD_TYPE_INVALID" elseif p1 == "CUSTOM_FORM_FIELD_TYPE_RADIO" then "CUSTOM_FORM_FIELD_TYPE_RADIO" elseif p1 == "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" else nil
	end
}

return {
	CustomFormData = T.CustomFormData,
	CustomFormDefinitionData = T.CustomFormDefinitionData,
	CustomFormSectionData = T.CustomFormSectionData,
	CustomFormFieldData = T.CustomFormFieldData,
	CustomFormOptionData = T.CustomFormOptionData,
	CustomFormResponseData = T.CustomFormResponseData,
	CustomFormAnswerData = T.CustomFormAnswerData,
	CustomFormResultsData = T.CustomFormResultsData,
	CustomFormFieldResultData = T.CustomFormFieldResultData,
	CustomFormOptionResultData = T.CustomFormOptionResultData,
	CustomFormFieldType = T.CustomFormFieldType
}