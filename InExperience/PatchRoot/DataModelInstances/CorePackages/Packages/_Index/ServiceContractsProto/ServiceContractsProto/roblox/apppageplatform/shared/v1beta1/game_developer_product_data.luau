-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then "" else p1.id,
		name = if p1 == nil or p1.name == nil then "" else p1.name,
		description = if p1 == nil or p1.description == nil then "" else p1.description,
		image_asset_id = if p1 == nil or p1.image_asset_id == nil then 0 else p1.image_asset_id,
		price_in_robux = if p1 == nil or p1.price_in_robux == nil then 0 else p1.price_in_robux,
		pending_receipt_count = if p1 == nil or p1.pending_receipt_count == nil then 0 else p1.pending_receipt_count,
		status_tooltip = if p1 == nil or p1.status_tooltip == nil then "" else p1.status_tooltip,
		base_price_in_robux = if p1 == nil or p1.base_price_in_robux == nil then 0 else p1.base_price_in_robux,
		is_discounted = p1 ~= nil and p1.is_discounted ~= nil and p1.is_discounted,
		is_purchasable = if p1 == nil or p1.is_purchasable == nil then nil else p1.is_purchasable
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.id ~= nil and self.id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.id)
	end
	if self.name ~= nil and self.name ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.name)
	end
	if self.description ~= nil and self.description ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.description)
	end
	if self.image_asset_id ~= nil and self.image_asset_id ~= 0 then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, self.image_asset_id)
	end
	if self.price_in_robux ~= nil and self.price_in_robux ~= 0 then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult5, WriteTagResult2_4, self.price_in_robux)
	end
	if self.pending_receipt_count ~= nil and self.pending_receipt_count ~= 0 then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult6, WriteTagResult2_5, self.pending_receipt_count)
	end
	if self.status_tooltip ~= nil and self.status_tooltip ~= "" then
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult7, WriteTagResult2_6, self.status_tooltip)
	end
	if self.base_price_in_robux ~= nil and self.base_price_in_robux ~= 0 then
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult9, WriteTagResult2_8, self.base_price_in_robux)
	end
	if self.is_discounted then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult8, WriteTagResult2_7, if self.is_discounted then 1 else 0)
	end
	if self.is_purchasable ~= nil then
		local WriteTagResult10, WriteTagResult2_9 = ProtoModule.writeTag(Buf, Count, 10, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult10, WriteTagResult2_9, if self.is_purchasable then 1 else 0)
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
			if Tag == 4 then
				NewModule.image_asset_id, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 5 then
				NewModule.price_in_robux, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 6 then
				NewModule.pending_receipt_count, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 8 then
				NewModule.base_price_in_robux, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 9 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_discounted = VarInt ~= 0
			elseif Tag == 10 then
				local VarInt1
				VarInt1, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_purchasable = VarInt1 ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.name = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer3)
			elseif Tag == 7 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.status_tooltip = buffer.tostring(Buffer4)
			else
				local VarInt2, VarInt2_1 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2_1 + VarInt2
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
	
	if self.id ~= nil and self.id ~= "" then
		T.id = self.id
	end
	if self.name ~= nil and self.name ~= "" then
		T.name = self.name
	end
	if self.description ~= nil and self.description ~= "" then
		T.description = self.description
	end
	if self.image_asset_id ~= nil and self.image_asset_id ~= 0 then
		T.imageAssetId = self.image_asset_id
	end
	if self.price_in_robux ~= nil and self.price_in_robux ~= 0 then
		T.priceInRobux = self.price_in_robux
	end
	if self.pending_receipt_count ~= nil and self.pending_receipt_count ~= 0 then
		T.pendingReceiptCount = self.pending_receipt_count
	end
	if self.status_tooltip ~= nil and self.status_tooltip ~= "" then
		T.statusTooltip = self.status_tooltip
	end
	if self.base_price_in_robux ~= nil and self.base_price_in_robux ~= 0 then
		T.basePriceInRobux = self.base_price_in_robux
	end
	if self.is_discounted then
		T.isDiscounted = self.is_discounted
	end
	if self.is_purchasable ~= nil then
		T.isPurchasable = self.is_purchasable
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.name ~= nil then
		NewModule.name = self.name
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.image_asset_id ~= nil then
		NewModule.image_asset_id = self.image_asset_id
	end
	if self.imageAssetId ~= nil then
		NewModule.image_asset_id = self.imageAssetId
	end
	if self.price_in_robux ~= nil then
		NewModule.price_in_robux = self.price_in_robux
	end
	if self.priceInRobux ~= nil then
		NewModule.price_in_robux = self.priceInRobux
	end
	if self.pending_receipt_count ~= nil then
		NewModule.pending_receipt_count = self.pending_receipt_count
	end
	if self.pendingReceiptCount ~= nil then
		NewModule.pending_receipt_count = self.pendingReceiptCount
	end
	if self.status_tooltip ~= nil then
		NewModule.status_tooltip = self.status_tooltip
	end
	if self.statusTooltip ~= nil then
		NewModule.status_tooltip = self.statusTooltip
	end
	if self.base_price_in_robux ~= nil then
		NewModule.base_price_in_robux = self.base_price_in_robux
	end
	if self.basePriceInRobux ~= nil then
		NewModule.base_price_in_robux = self.basePriceInRobux
	end
	if self.is_discounted ~= nil then
		NewModule.is_discounted = self.is_discounted
	end
	if self.isDiscounted ~= nil then
		NewModule.is_discounted = self.isDiscounted
	end
	if self.is_purchasable ~= nil then
		NewModule.is_purchasable = self.is_purchasable
	end
	if self.isPurchasable ~= nil then
		NewModule.is_purchasable = self.isPurchasable
	end
	return NewModule
end

Module.descriptor = {
	name = "GameDeveloperProductData",
	fullName = "roblox.apppageplatform.shared.v1beta1.GameDeveloperProductData"
}
local Data = { GameDeveloperProductData = Module }
TypeRegistryModule.default:register(Data.GameDeveloperProductData)

return { GameDeveloperProductData = Data.GameDeveloperProductData }