-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.8ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		taxonomy_id = if p1 == nil or p1.taxonomy_id == nil then nil else p1.taxonomy_id,
		taxonomy_name = if p1 == nil or p1.taxonomy_name == nil then "" else p1.taxonomy_name
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.taxonomy_id ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.taxonomy_id)
	end
	if self.taxonomy_name ~= nil and self.taxonomy_name ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.taxonomy_name)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy)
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
				NewModule.taxonomy_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.taxonomy_name = buffer.tostring(Buffer2)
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
	
	if self.taxonomy_id ~= nil then
		T.taxonomyId = self.taxonomy_id
	end
	if self.taxonomy_name ~= nil and self.taxonomy_name ~= "" then
		T.taxonomyName = self.taxonomy_name
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	
	if self.taxonomy_id ~= nil then
		NewModule.taxonomy_id = self.taxonomy_id
	end
	if self.taxonomyId ~= nil then
		NewModule.taxonomy_id = self.taxonomyId
	end
	if self.taxonomy_name ~= nil then
		NewModule.taxonomy_name = self.taxonomy_name
	end
	if self.taxonomyName ~= nil then
		NewModule.taxonomy_name = self.taxonomyName
	end
	return NewModule
end

Module.descriptor = {
	name = "MarketplaceCatalogTaxonomyNode",
	fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogTaxonomyNode"
}
local Data = { MarketplaceCatalogTaxonomyNode = Module }
TypeRegistryModule.default:register(Data.MarketplaceCatalogTaxonomyNode)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		days = if p1 == nil or p1.days == nil then 0 else p1.days,
		price = if p1 == nil or p1.price == nil then 0 else p1.price,
		selected = if p1 == nil or p1.selected == nil then nil else p1.selected
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.days ~= nil and self.days ~= 0 then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, self.days)
	end
	if self.price ~= nil and self.price ~= 0 then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, self.price)
	end
	if self.selected ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult3, WriteTagResult2_2, if self.selected then 1 else 0)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module1.decode(Buf)
	-- upvalues: Module1 (copy), ProtoModule (copy)
	local NewModule = Module1.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 1 then
				NewModule.days, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 2 then
				NewModule.price, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 3 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.selected = VarInt ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			local VarInt1, VarInt2 = ProtoModule.readVarInt(Buf, A)
			A = VarInt2 + VarInt1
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
	
	if self.days ~= nil and self.days ~= 0 then
		T.days = self.days
	end
	if self.price ~= nil and self.price ~= 0 then
		T.price = self.price
	end
	if self.selected ~= nil then
		T.selected = self.selected
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new()
	
	if self.days ~= nil then
		NewModule.days = self.days
	end
	if self.price ~= nil then
		NewModule.price = self.price
	end
	if self.selected ~= nil then
		NewModule.selected = self.selected
	end
	return NewModule
end

Module1.descriptor = {
	name = "MarketplaceCatalogTimedOption",
	fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogTimedOption"
}
Data.MarketplaceCatalogTimedOption = Module1
TypeRegistryModule.default:register(Data.MarketplaceCatalogTimedOption)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		name = if p1 == nil or p1.name == nil then "" else p1.name,
		value = if p1 == nil or p1.value == nil then "" else p1.value
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.name ~= nil and self.name ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.name)
	end
	if self.value ~= nil and self.value ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.value)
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
				NewModule.name = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.value = buffer.tostring(Buffer2)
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
	
	if self.name ~= nil and self.name ~= "" then
		T.name = self.name
	end
	if self.value ~= nil and self.value ~= "" then
		T.value = self.value
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy)
	local NewModule = Module2.new()
	
	if self.name ~= nil then
		NewModule.name = self.name
	end
	if self.value ~= nil then
		NewModule.value = self.value
	end
	return NewModule
end

Module2.descriptor = {
	name = "MarketplaceCatalogVariantAttribute",
	fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogVariantAttribute"
}
Data.MarketplaceCatalogVariantAttribute = Module2
TypeRegistryModule.default:register(Data.MarketplaceCatalogVariantAttribute)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then "" else p1.id,
		asset_type = if p1 == nil or p1.asset_type == nil then nil else p1.asset_type,
		type = if p1 == nil or p1.type == nil then "" else p1.type
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.id ~= nil and self.id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.id)
	end
	if self.asset_type ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.asset_type)
	end
	if self.type ~= nil and self.type ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.type)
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
				NewModule.id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.asset_type = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.type = buffer.tostring(Buffer3)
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
	
	if self.id ~= nil and self.id ~= "" then
		T.id = self.id
	end
	if self.asset_type ~= nil then
		T.assetType = self.asset_type
	end
	if self.type ~= nil and self.type ~= "" then
		T.type = self.type
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy)
	local NewModule = Module3.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.asset_type ~= nil then
		NewModule.asset_type = self.asset_type
	end
	if self.assetType ~= nil then
		NewModule.asset_type = self.assetType
	end
	if self.type ~= nil then
		NewModule.type = self.type
	end
	return NewModule
end

Module3.descriptor = {
	name = "MarketplaceCatalogBundledItem",
	fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogBundledItem"
}
Data.MarketplaceCatalogBundledItem = Module3
TypeRegistryModule.default:register(Data.MarketplaceCatalogBundledItem)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then nil else p1.id,
		license_type = if p1 == nil or p1.license_type == nil then "" else p1.license_type,
		badge_asset_id = if p1 == nil or p1.badge_asset_id == nil then nil else p1.badge_asset_id,
		name = if p1 == nil or p1.name == nil then nil else p1.name,
		license_display_name = if p1 == nil or p1.license_display_name == nil then nil else p1.license_display_name
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.id ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.id)
	end
	if self.license_type ~= nil and self.license_type ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.license_type)
	end
	if self.badge_asset_id ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.badge_asset_id)
	end
	if self.name ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.name)
	end
	if self.license_display_name ~= nil then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.license_display_name)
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
				NewModule.id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.license_type = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.badge_asset_id = buffer.tostring(Buffer3)
			elseif Tag == 4 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.name = buffer.tostring(Buffer4)
			elseif Tag == 5 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.license_display_name = buffer.tostring(Buffer5)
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
	
	if self.id ~= nil then
		T.id = self.id
	end
	if self.license_type ~= nil and self.license_type ~= "" then
		T.licenseType = self.license_type
	end
	if self.badge_asset_id ~= nil then
		T.badgeAssetId = self.badge_asset_id
	end
	if self.name ~= nil then
		T.name = self.name
	end
	if self.license_display_name ~= nil then
		T.licenseDisplayName = self.license_display_name
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy)
	local NewModule = Module4.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.license_type ~= nil then
		NewModule.license_type = self.license_type
	end
	if self.licenseType ~= nil then
		NewModule.license_type = self.licenseType
	end
	if self.badge_asset_id ~= nil then
		NewModule.badge_asset_id = self.badge_asset_id
	end
	if self.badgeAssetId ~= nil then
		NewModule.badge_asset_id = self.badgeAssetId
	end
	if self.name ~= nil then
		NewModule.name = self.name
	end
	if self.license_display_name ~= nil then
		NewModule.license_display_name = self.license_display_name
	end
	if self.licenseDisplayName ~= nil then
		NewModule.license_display_name = self.licenseDisplayName
	end
	return NewModule
end

Module4.descriptor = {
	name = "MarketplaceCatalogItemLicensing",
	fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogItemLicensing"
}
Data.MarketplaceCatalogItemLicensing = Module4
TypeRegistryModule.default:register(Data.MarketplaceCatalogItemLicensing)

return {
	MarketplaceCatalogTaxonomyNode = Data.MarketplaceCatalogTaxonomyNode,
	MarketplaceCatalogTimedOption = Data.MarketplaceCatalogTimedOption,
	MarketplaceCatalogVariantAttribute = Data.MarketplaceCatalogVariantAttribute,
	MarketplaceCatalogBundledItem = Data.MarketplaceCatalogBundledItem,
	MarketplaceCatalogItemLicensing = Data.MarketplaceCatalogItemLicensing
}