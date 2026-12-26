-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 33.2ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local _ = require(script.Parent.custom_options)
local MarketplaceCatalogItemCommonModule = require(script.Parent.marketplace_catalog_item_common)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then "" else p1.id,
		name = if p1 == nil or p1.name == nil then "" else p1.name,
		creator_name = if p1 == nil or p1.creator_name == nil then "" else p1.creator_name,
		creator_has_verified_badge = p1 ~= nil and p1.creator_has_verified_badge ~= nil and p1.creator_has_verified_badge,
		bundle_type = if p1 == nil or p1.bundle_type == nil then "" else p1.bundle_type,
		price = if p1 == nil or p1.price == nil then 0 else p1.price,
		description = if p1 == nil or p1.description == nil then nil else p1.description,
		creator_id = if p1 == nil or p1.creator_id == nil then nil else p1.creator_id,
		creator_type = if p1 == nil or p1.creator_type == nil then nil else p1.creator_type,
		creating_universe_id = if p1 == nil or p1.creating_universe_id == nil then nil else p1.creating_universe_id,
		taxonomy = if p1 == nil or p1.taxonomy == nil then {} else p1.taxonomy,
		render_properties = if p1 == nil or p1.render_properties == nil then {} else p1.render_properties,
		item_restrictions = if p1 == nil or p1.item_restrictions == nil then {} else p1.item_restrictions,
		is_high_definition = if p1 == nil or p1.is_high_definition == nil then nil else p1.is_high_definition,
		is_pbr = if p1 == nil or p1.is_pbr == nil then nil else p1.is_pbr,
		has_resellers = if p1 == nil or p1.has_resellers == nil then nil else p1.has_resellers,
		lowest_price = if p1 == nil or p1.lowest_price == nil then nil else p1.lowest_price,
		lowest_resale_price = if p1 == nil or p1.lowest_resale_price == nil then nil else p1.lowest_resale_price,
		total_quantity = if p1 == nil or p1.total_quantity == nil then nil else p1.total_quantity,
		units_available_for_consumption = if p1 == nil or p1.units_available_for_consumption == nil then nil else p1.units_available_for_consumption,
		favorite_count = if p1 == nil or p1.favorite_count == nil then nil else p1.favorite_count,
		timed_options = if p1 == nil or p1.timed_options == nil then {} else p1.timed_options,
		collectible_item_id = if p1 == nil or p1.collectible_item_id == nil then nil else p1.collectible_item_id,
		is_off_sale = if p1 == nil or p1.is_off_sale == nil then nil else p1.is_off_sale,
		sale_location_type = if p1 == nil or p1.sale_location_type == nil then nil else p1.sale_location_type,
		item_status = if p1 == nil or p1.item_status == nil then {} else p1.item_status,
		price_status = if p1 == nil or p1.price_status == nil then nil else p1.price_status,
		product_id = if p1 == nil or p1.product_id == nil then nil else p1.product_id,
		owned = if p1 == nil or p1.owned == nil then nil else p1.owned,
		is_purchasable = if p1 == nil or p1.is_purchasable == nil then nil else p1.is_purchasable,
		variant_attributes = if p1 == nil or p1.variant_attributes == nil then {} else p1.variant_attributes,
		genres = if p1 == nil or p1.genres == nil then {} else p1.genres,
		bundled_items = if p1 == nil or p1.bundled_items == nil then {} else p1.bundled_items,
		is_recolorable = if p1 == nil or p1.is_recolorable == nil then nil else p1.is_recolorable,
		licensing = if p1 == nil or p1.licensing == nil then nil else p1.licensing,
		original_price = if p1 == nil or p1.original_price == nil then nil else p1.original_price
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
	if self.creator_name ~= nil and self.creator_name ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.creator_name)
	end
	if self.creator_has_verified_badge then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, if self.creator_has_verified_badge then 1 else 0)
	end
	if self.bundle_type ~= nil and self.bundle_type ~= "" then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.bundle_type)
	end
	if self.price ~= nil and self.price ~= 0 then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult6, WriteTagResult2_5, self.price)
	end
	if self.description ~= nil then
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult7, WriteTagResult2_6, self.description)
	end
	if self.creator_id ~= nil then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult8, WriteTagResult2_7, self.creator_id)
	end
	if self.creator_type ~= nil then
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult9, WriteTagResult2_8, self.creator_type)
	end
	if self.creating_universe_id ~= nil then
		local WriteTagResult11, WriteTagResult2_10 = ProtoModule.writeTag(Buf, Count, 10, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult11, WriteTagResult2_10, self.creating_universe_id)
	end
	if self.taxonomy ~= nil and #self.taxonomy > 0 then
		for _, Value in self.taxonomy do
			local EncodeResult = Value:encode()
			local WriteTagResult12, WriteTagResult2_11 = ProtoModule.writeTag(Buf, Count, 11, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult12, WriteTagResult2_11, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.render_properties ~= nil and #self.render_properties > 0 then
		for _, RenderProperty in self.render_properties do
			local WriteTagResult14, WriteTagResult2_13 = ProtoModule.writeTag(Buf, Count, 12, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult14, WriteTagResult2_13, RenderProperty)
		end
	end
	if self.item_restrictions ~= nil and #self.item_restrictions > 0 then
		for _, ItemRestriction in self.item_restrictions do
			local WriteTagResult16, WriteTagResult2_15 = ProtoModule.writeTag(Buf, Count, 13, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult16, WriteTagResult2_15, ItemRestriction)
		end
	end
	if self.is_high_definition ~= nil then
		local WriteTagResult17, WriteTagResult2_16 = ProtoModule.writeTag(Buf, Count, 14, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult17, WriteTagResult2_16, if self.is_high_definition then 1 else 0)
	end
	if self.is_pbr ~= nil then
		local WriteTagResult18, WriteTagResult2_17 = ProtoModule.writeTag(Buf, Count, 15, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult18, WriteTagResult2_17, if self.is_pbr then 1 else 0)
	end
	if self.has_resellers ~= nil then
		local WriteTagResult19, WriteTagResult2_18 = ProtoModule.writeTag(Buf, Count, 16, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult19, WriteTagResult2_18, if self.has_resellers then 1 else 0)
	end
	if self.lowest_price ~= nil then
		local WriteTagResult20, WriteTagResult2_19 = ProtoModule.writeTag(Buf, Count, 17, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult20, WriteTagResult2_19, self.lowest_price)
	end
	if self.lowest_resale_price ~= nil then
		local WriteTagResult10, WriteTagResult2_9 = ProtoModule.writeTag(Buf, Count, 18, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult10, WriteTagResult2_9, self.lowest_resale_price)
	end
	if self.total_quantity ~= nil then
		local WriteTagResult21, WriteTagResult2_20 = ProtoModule.writeTag(Buf, Count, 19, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult21, WriteTagResult2_20, self.total_quantity)
	end
	if self.units_available_for_consumption ~= nil then
		local WriteTagResult13, WriteTagResult2_12 = ProtoModule.writeTag(Buf, Count, 20, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult13, WriteTagResult2_12, self.units_available_for_consumption)
	end
	if self.favorite_count ~= nil then
		local WriteTagResult22, WriteTagResult2_21 = ProtoModule.writeTag(Buf, Count, 21, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult22, WriteTagResult2_21, self.favorite_count)
	end
	if self.timed_options ~= nil and #self.timed_options > 0 then
		for _, TimedOption in self.timed_options do
			local EncodeResult = TimedOption:encode()
			local WriteTagResult23, WriteTagResult2_22 = ProtoModule.writeTag(Buf, Count, 22, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult23, WriteTagResult2_22, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.collectible_item_id ~= nil then
		local WriteTagResult24, WriteTagResult2_23 = ProtoModule.writeTag(Buf, Count, 23, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult24, WriteTagResult2_23, self.collectible_item_id)
	end
	if self.is_off_sale ~= nil then
		local WriteTagResult25, WriteTagResult2_24 = ProtoModule.writeTag(Buf, Count, 24, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult25, WriteTagResult2_24, if self.is_off_sale then 1 else 0)
	end
	if self.sale_location_type ~= nil then
		local WriteTagResult26, WriteTagResult2_25 = ProtoModule.writeTag(Buf, Count, 25, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult26, WriteTagResult2_25, self.sale_location_type)
	end
	if self.item_status ~= nil and #self.item_status > 0 then
		for _, Value1 in self.item_status do
			local WriteTagResult27, WriteTagResult2_26 = ProtoModule.writeTag(Buf, Count, 26, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult27, WriteTagResult2_26, Value1)
		end
	end
	if self.price_status ~= nil then
		local WriteTagResult28, WriteTagResult2_27 = ProtoModule.writeTag(Buf, Count, 27, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult28, WriteTagResult2_27, self.price_status)
	end
	if self.product_id ~= nil then
		local WriteTagResult29, WriteTagResult2_28 = ProtoModule.writeTag(Buf, Count, 28, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult29, WriteTagResult2_28, self.product_id)
	end
	if self.owned ~= nil then
		local WriteTagResult30, WriteTagResult2_29 = ProtoModule.writeTag(Buf, Count, 29, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult30, WriteTagResult2_29, if self.owned then 1 else 0)
	end
	if self.is_purchasable ~= nil then
		local WriteTagResult31, WriteTagResult2_30 = ProtoModule.writeTag(Buf, Count, 30, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult31, WriteTagResult2_30, if self.is_purchasable then 1 else 0)
	end
	if self.variant_attributes ~= nil and #self.variant_attributes > 0 then
		for _, VariantAttribute in self.variant_attributes do
			local EncodeResult = VariantAttribute:encode()
			local WriteTagResult32, WriteTagResult2_31 = ProtoModule.writeTag(Buf, Count, 31, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult32, WriteTagResult2_31, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.genres ~= nil and #self.genres > 0 then
		for _, Genre in self.genres do
			local WriteTagResult33, WriteTagResult2_32 = ProtoModule.writeTag(Buf, Count, 32, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult33, WriteTagResult2_32, Genre)
		end
	end
	if self.bundled_items ~= nil and #self.bundled_items > 0 then
		for _, BundledItem in self.bundled_items do
			local EncodeResult = BundledItem:encode()
			local WriteTagResult34, WriteTagResult2_33 = ProtoModule.writeTag(Buf, Count, 33, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult34, WriteTagResult2_33, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.is_recolorable ~= nil then
		local WriteTagResult35, WriteTagResult2_34 = ProtoModule.writeTag(Buf, Count, 34, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult35, WriteTagResult2_34, if self.is_recolorable then 1 else 0)
	end
	if self.licensing ~= nil then
		local EncodeResult = self.licensing:encode()
		local WriteTagResult36, WriteTagResult2_35 = ProtoModule.writeTag(Buf, Count, 35, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult36, WriteTagResult2_35, EncodeResult, buffer.len(EncodeResult))
	end
	if self.original_price ~= nil then
		local WriteTagResult15, WriteTagResult2_14 = ProtoModule.writeTag(Buf, Count, 36, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult15, WriteTagResult2_14, self.original_price)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy), MarketplaceCatalogItemCommonModule (copy)
	local NewModule = Module.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 4 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.creator_has_verified_badge = VarInt ~= 0
			elseif Tag == 6 then
				NewModule.price, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 14 then
				local VarInt1
				VarInt1, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_high_definition = VarInt1 ~= 0
			elseif Tag == 15 then
				local VarInt2
				VarInt2, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_pbr = VarInt2 ~= 0
			elseif Tag == 16 then
				local VarInt3
				VarInt3, A = ProtoModule.readVarInt(Buf, A)
				NewModule.has_resellers = VarInt3 ~= 0
			elseif Tag == 17 then
				NewModule.lowest_price, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 18 then
				NewModule.lowest_resale_price, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 19 then
				NewModule.total_quantity, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 20 then
				NewModule.units_available_for_consumption, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 21 then
				NewModule.favorite_count, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 24 then
				local VarInt4
				VarInt4, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_off_sale = VarInt4 ~= 0
			elseif Tag == 29 then
				local VarInt5
				VarInt5, A = ProtoModule.readVarInt(Buf, A)
				NewModule.owned = VarInt5 ~= 0
			elseif Tag == 30 then
				local VarInt6
				VarInt6, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_purchasable = VarInt6 ~= 0
			elseif Tag == 34 then
				local VarInt7
				VarInt7, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_recolorable = VarInt7 ~= 0
			elseif Tag == 36 then
				NewModule.original_price, A = ProtoModule.readVarIntI64(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.id = buffer.tostring(Buffer2)
			elseif Tag == 2 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.name = buffer.tostring(Buffer3)
			elseif Tag == 3 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creator_name = buffer.tostring(Buffer4)
			elseif Tag == 5 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.bundle_type = buffer.tostring(Buffer5)
			elseif Tag == 7 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer6)
			elseif Tag == 8 then
				local Buffer7
				Buffer7, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creator_id = buffer.tostring(Buffer7)
			elseif Tag == 9 then
				local Buffer8
				Buffer8, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creator_type = buffer.tostring(Buffer8)
			elseif Tag == 10 then
				local Buffer9
				Buffer9, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creating_universe_id = buffer.tostring(Buffer9)
			elseif Tag == 11 then
				local Buffer10
				Buffer10, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.taxonomy, MarketplaceCatalogItemCommonModule.MarketplaceCatalogTaxonomyNode.decode(Buffer10))
			elseif Tag == 12 then
				local Buffer11
				Buffer11, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.render_properties, buffer.tostring(Buffer11))
			elseif Tag == 13 then
				local Buffer13
				Buffer13, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.item_restrictions, buffer.tostring(Buffer13))
			elseif Tag == 22 then
				local Buffer14
				Buffer14, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.timed_options, MarketplaceCatalogItemCommonModule.MarketplaceCatalogTimedOption.decode(Buffer14))
			elseif Tag == 23 then
				local Buffer15
				Buffer15, A = ProtoModule.readBuffer(Buf, A)
				NewModule.collectible_item_id = buffer.tostring(Buffer15)
			elseif Tag == 25 then
				local Buffer12
				Buffer12, A = ProtoModule.readBuffer(Buf, A)
				NewModule.sale_location_type = buffer.tostring(Buffer12)
			elseif Tag == 26 then
				local Buffer16
				Buffer16, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.item_status, buffer.tostring(Buffer16))
			elseif Tag == 27 then
				local Buffer17
				Buffer17, A = ProtoModule.readBuffer(Buf, A)
				NewModule.price_status = buffer.tostring(Buffer17)
			elseif Tag == 28 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.product_id = buffer.tostring(Buffer1)
			elseif Tag == 31 then
				local Buffer18
				Buffer18, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.variant_attributes, MarketplaceCatalogItemCommonModule.MarketplaceCatalogVariantAttribute.decode(Buffer18))
			elseif Tag == 32 then
				local Buffer19
				Buffer19, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.genres, buffer.tostring(Buffer19))
			elseif Tag == 33 then
				local Buffer20
				Buffer20, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.bundled_items, MarketplaceCatalogItemCommonModule.MarketplaceCatalogBundledItem.decode(Buffer20))
			elseif Tag == 35 then
				local Buffer21
				Buffer21, A = ProtoModule.readBuffer(Buf, A)
				NewModule.licensing = MarketplaceCatalogItemCommonModule.MarketplaceCatalogItemLicensing.decode(Buffer21)
			else
				local VarInt8, VarInt2_1 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2_1 + VarInt8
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
	if self.creator_name ~= nil and self.creator_name ~= "" then
		T.creatorName = self.creator_name
	end
	if self.creator_has_verified_badge then
		T.creatorHasVerifiedBadge = self.creator_has_verified_badge
	end
	if self.bundle_type ~= nil and self.bundle_type ~= "" then
		T.bundleType = self.bundle_type
	end
	if self.price ~= nil and self.price ~= 0 then
		T.price = self.price
	end
	if self.description ~= nil then
		T.description = self.description
	end
	if self.creator_id ~= nil then
		T.creatorId = self.creator_id
	end
	if self.creator_type ~= nil then
		T.creatorType = self.creator_type
	end
	if self.creating_universe_id ~= nil then
		T.creatingUniverseId = self.creating_universe_id
	end
	if self.taxonomy ~= nil and #self.taxonomy > 0 then
		local Taxonomy = {}
		
		for _, Value in self.taxonomy do
			table.insert(Taxonomy, Value:jsonEncode())
		end
		T.taxonomy = Taxonomy
	end
	if self.render_properties ~= nil and #self.render_properties > 0 then
		local RenderProperties = {}
		
		for _, RenderProperty in self.render_properties do
			table.insert(RenderProperties, RenderProperty)
		end
		T.renderProperties = RenderProperties
	end
	if self.item_restrictions ~= nil and #self.item_restrictions > 0 then
		local ItemRestrictions = {}
		
		for _, ItemRestriction in self.item_restrictions do
			table.insert(ItemRestrictions, ItemRestriction)
		end
		T.itemRestrictions = ItemRestrictions
	end
	if self.is_high_definition ~= nil then
		T.isHighDefinition = self.is_high_definition
	end
	if self.is_pbr ~= nil then
		T.isPbr = self.is_pbr
	end
	if self.has_resellers ~= nil then
		T.hasResellers = self.has_resellers
	end
	if self.lowest_price ~= nil then
		T.lowestPrice = self.lowest_price
	end
	if self.lowest_resale_price ~= nil then
		T.lowestResalePrice = self.lowest_resale_price
	end
	if self.total_quantity ~= nil then
		T.totalQuantity = self.total_quantity
	end
	if self.units_available_for_consumption ~= nil then
		T.unitsAvailableForConsumption = self.units_available_for_consumption
	end
	if self.favorite_count ~= nil then
		T.favoriteCount = self.favorite_count
	end
	if self.timed_options ~= nil and #self.timed_options > 0 then
		local TimedOptions = {}
		
		for _, TimedOption in self.timed_options do
			table.insert(TimedOptions, TimedOption:jsonEncode())
		end
		T.timedOptions = TimedOptions
	end
	if self.collectible_item_id ~= nil then
		T.collectibleItemId = self.collectible_item_id
	end
	if self.is_off_sale ~= nil then
		T.isOffSale = self.is_off_sale
	end
	if self.sale_location_type ~= nil then
		T.saleLocationType = self.sale_location_type
	end
	if self.item_status ~= nil and #self.item_status > 0 then
		local ItemStatus = {}
		
		for _, Value1 in self.item_status do
			table.insert(ItemStatus, Value1)
		end
		T.itemStatus = ItemStatus
	end
	if self.price_status ~= nil then
		T.priceStatus = self.price_status
	end
	if self.product_id ~= nil then
		T.productId = self.product_id
	end
	if self.owned ~= nil then
		T.owned = self.owned
	end
	if self.is_purchasable ~= nil then
		T.isPurchasable = self.is_purchasable
	end
	if self.variant_attributes ~= nil and #self.variant_attributes > 0 then
		local VariantAttributes = {}
		
		for _, VariantAttribute in self.variant_attributes do
			table.insert(VariantAttributes, VariantAttribute:jsonEncode())
		end
		T.variantAttributes = VariantAttributes
	end
	if self.genres ~= nil and #self.genres > 0 then
		local Genres = {}
		
		for _, Genre in self.genres do
			table.insert(Genres, Genre)
		end
		T.genres = Genres
	end
	if self.bundled_items ~= nil and #self.bundled_items > 0 then
		local BundledItems = {}
		
		for _, BundledItem in self.bundled_items do
			table.insert(BundledItems, BundledItem:jsonEncode())
		end
		T.bundledItems = BundledItems
	end
	if self.is_recolorable ~= nil then
		T.isRecolorable = self.is_recolorable
	end
	if self.licensing ~= nil then
		T.licensing = self.licensing:jsonEncode()
	end
	if self.original_price ~= nil then
		T.originalPrice = self.original_price
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), MarketplaceCatalogItemCommonModule (copy)
	local NewModule = Module.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.name ~= nil then
		NewModule.name = self.name
	end
	if self.creator_name ~= nil then
		NewModule.creator_name = self.creator_name
	end
	if self.creatorName ~= nil then
		NewModule.creator_name = self.creatorName
	end
	if self.creator_has_verified_badge ~= nil then
		NewModule.creator_has_verified_badge = self.creator_has_verified_badge
	end
	if self.creatorHasVerifiedBadge ~= nil then
		NewModule.creator_has_verified_badge = self.creatorHasVerifiedBadge
	end
	if self.bundle_type ~= nil then
		NewModule.bundle_type = self.bundle_type
	end
	if self.bundleType ~= nil then
		NewModule.bundle_type = self.bundleType
	end
	if self.price ~= nil then
		NewModule.price = self.price
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.creator_id ~= nil then
		NewModule.creator_id = self.creator_id
	end
	if self.creatorId ~= nil then
		NewModule.creator_id = self.creatorId
	end
	if self.creator_type ~= nil then
		NewModule.creator_type = self.creator_type
	end
	if self.creatorType ~= nil then
		NewModule.creator_type = self.creatorType
	end
	if self.creating_universe_id ~= nil then
		NewModule.creating_universe_id = self.creating_universe_id
	end
	if self.creatingUniverseId ~= nil then
		NewModule.creating_universe_id = self.creatingUniverseId
	end
	if self.taxonomy ~= nil then
		local Taxonomy = {}
		
		for _, Value in self.taxonomy do
			table.insert(Taxonomy, MarketplaceCatalogItemCommonModule.MarketplaceCatalogTaxonomyNode.jsonDecode(Value))
		end
		NewModule.taxonomy = Taxonomy
	end
	if self.render_properties ~= nil then
		local Render_properties = {}
		
		for _, RenderProperty in self.render_properties do
			table.insert(Render_properties, RenderProperty)
		end
		NewModule.render_properties = Render_properties
	end
	if self.renderProperties ~= nil then
		local Render_properties = {}
		
		for _, RenderProperty1 in self.renderProperties do
			table.insert(Render_properties, RenderProperty1)
		end
		NewModule.render_properties = Render_properties
	end
	if self.item_restrictions ~= nil then
		local Item_restrictions = {}
		
		for _, ItemRestriction in self.item_restrictions do
			table.insert(Item_restrictions, ItemRestriction)
		end
		NewModule.item_restrictions = Item_restrictions
	end
	if self.itemRestrictions ~= nil then
		local Item_restrictions = {}
		
		for _, ItemRestriction1 in self.itemRestrictions do
			table.insert(Item_restrictions, ItemRestriction1)
		end
		NewModule.item_restrictions = Item_restrictions
	end
	if self.is_high_definition ~= nil then
		NewModule.is_high_definition = self.is_high_definition
	end
	if self.isHighDefinition ~= nil then
		NewModule.is_high_definition = self.isHighDefinition
	end
	if self.is_pbr ~= nil then
		NewModule.is_pbr = self.is_pbr
	end
	if self.isPbr ~= nil then
		NewModule.is_pbr = self.isPbr
	end
	if self.has_resellers ~= nil then
		NewModule.has_resellers = self.has_resellers
	end
	if self.hasResellers ~= nil then
		NewModule.has_resellers = self.hasResellers
	end
	if self.lowest_price ~= nil then
		NewModule.lowest_price = self.lowest_price
	end
	if self.lowestPrice ~= nil then
		NewModule.lowest_price = self.lowestPrice
	end
	if self.lowest_resale_price ~= nil then
		NewModule.lowest_resale_price = self.lowest_resale_price
	end
	if self.lowestResalePrice ~= nil then
		NewModule.lowest_resale_price = self.lowestResalePrice
	end
	if self.total_quantity ~= nil then
		NewModule.total_quantity = self.total_quantity
	end
	if self.totalQuantity ~= nil then
		NewModule.total_quantity = self.totalQuantity
	end
	if self.units_available_for_consumption ~= nil then
		NewModule.units_available_for_consumption = self.units_available_for_consumption
	end
	if self.unitsAvailableForConsumption ~= nil then
		NewModule.units_available_for_consumption = self.unitsAvailableForConsumption
	end
	if self.favorite_count ~= nil then
		NewModule.favorite_count = self.favorite_count
	end
	if self.favoriteCount ~= nil then
		NewModule.favorite_count = self.favoriteCount
	end
	if self.timed_options ~= nil then
		local Timed_options = {}
		
		for _, TimedOption in self.timed_options do
			table.insert(Timed_options, MarketplaceCatalogItemCommonModule.MarketplaceCatalogTimedOption.jsonDecode(TimedOption))
		end
		NewModule.timed_options = Timed_options
	end
	if self.timedOptions ~= nil then
		local Timed_options = {}
		
		for _, TimedOption1 in self.timedOptions do
			table.insert(Timed_options, MarketplaceCatalogItemCommonModule.MarketplaceCatalogTimedOption.jsonDecode(TimedOption1))
		end
		NewModule.timed_options = Timed_options
	end
	if self.collectible_item_id ~= nil then
		NewModule.collectible_item_id = self.collectible_item_id
	end
	if self.collectibleItemId ~= nil then
		NewModule.collectible_item_id = self.collectibleItemId
	end
	if self.is_off_sale ~= nil then
		NewModule.is_off_sale = self.is_off_sale
	end
	if self.isOffSale ~= nil then
		NewModule.is_off_sale = self.isOffSale
	end
	if self.sale_location_type ~= nil then
		NewModule.sale_location_type = self.sale_location_type
	end
	if self.saleLocationType ~= nil then
		NewModule.sale_location_type = self.saleLocationType
	end
	if self.item_status ~= nil then
		local Item_status = {}
		
		for _, Value1 in self.item_status do
			table.insert(Item_status, Value1)
		end
		NewModule.item_status = Item_status
	end
	if self.itemStatus ~= nil then
		local Item_status = {}
		
		for _, Value2 in self.itemStatus do
			table.insert(Item_status, Value2)
		end
		NewModule.item_status = Item_status
	end
	if self.price_status ~= nil then
		NewModule.price_status = self.price_status
	end
	if self.priceStatus ~= nil then
		NewModule.price_status = self.priceStatus
	end
	if self.product_id ~= nil then
		NewModule.product_id = self.product_id
	end
	if self.productId ~= nil then
		NewModule.product_id = self.productId
	end
	if self.owned ~= nil then
		NewModule.owned = self.owned
	end
	if self.is_purchasable ~= nil then
		NewModule.is_purchasable = self.is_purchasable
	end
	if self.isPurchasable ~= nil then
		NewModule.is_purchasable = self.isPurchasable
	end
	if self.variant_attributes ~= nil then
		local Variant_attributes = {}
		
		for _, VariantAttribute in self.variant_attributes do
			table.insert(Variant_attributes, MarketplaceCatalogItemCommonModule.MarketplaceCatalogVariantAttribute.jsonDecode(VariantAttribute))
		end
		NewModule.variant_attributes = Variant_attributes
	end
	if self.variantAttributes ~= nil then
		local Variant_attributes1 = {}
		
		for _, VariantAttribute1 in self.variantAttributes do
			table.insert(Variant_attributes1, MarketplaceCatalogItemCommonModule.MarketplaceCatalogVariantAttribute.jsonDecode(VariantAttribute1))
		end
		NewModule.variant_attributes = Variant_attributes1
	end
	if self.genres ~= nil then
		local Genres = {}
		
		for _, Genre in self.genres do
			table.insert(Genres, Genre)
		end
		NewModule.genres = Genres
	end
	if self.bundled_items ~= nil then
		local Bundled_items = {}
		
		for _, BundledItem in self.bundled_items do
			table.insert(Bundled_items, MarketplaceCatalogItemCommonModule.MarketplaceCatalogBundledItem.jsonDecode(BundledItem))
		end
		NewModule.bundled_items = Bundled_items
	end
	if self.bundledItems ~= nil then
		local Bundled_items1 = {}
		
		for _, BundledItem1 in self.bundledItems do
			table.insert(Bundled_items1, MarketplaceCatalogItemCommonModule.MarketplaceCatalogBundledItem.jsonDecode(BundledItem1))
		end
		NewModule.bundled_items = Bundled_items1
	end
	if self.is_recolorable ~= nil then
		NewModule.is_recolorable = self.is_recolorable
	end
	if self.isRecolorable ~= nil then
		NewModule.is_recolorable = self.isRecolorable
	end
	if self.licensing ~= nil then
		NewModule.licensing = MarketplaceCatalogItemCommonModule.MarketplaceCatalogItemLicensing.jsonDecode(self.licensing)
	end
	if self.original_price ~= nil then
		NewModule.original_price = self.original_price
	end
	if self.originalPrice ~= nil then
		NewModule.original_price = self.originalPrice
	end
	return NewModule
end

Module.descriptor = {
	name = "MarketplaceBundleData",
	fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceBundleData"
}
local Data = { MarketplaceBundleData = Module }
TypeRegistryModule.default:register(Data.MarketplaceBundleData)

return { MarketplaceBundleData = Data.MarketplaceBundleData }