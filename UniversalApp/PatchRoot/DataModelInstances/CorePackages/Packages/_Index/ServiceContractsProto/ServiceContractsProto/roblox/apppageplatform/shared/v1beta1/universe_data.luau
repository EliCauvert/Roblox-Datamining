-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 32.4ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local _ = require(script.Parent.custom_options)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then nil else p1.id,
		name = if p1 == nil or p1.name == nil then nil else p1.name,
		description = if p1 == nil or p1.description == nil then nil else p1.description,
		root_place_id = if p1 == nil or p1.root_place_id == nil then nil else p1.root_place_id,
		creator_type = if p1 == nil or p1.creator_type == nil then nil else p1.creator_type,
		creator_id = if p1 == nil or p1.creator_id == nil then nil else p1.creator_id,
		player_count = if p1 == nil or p1.player_count == nil then nil else p1.player_count,
		total_up_votes = if p1 == nil or p1.total_up_votes == nil then nil else p1.total_up_votes,
		total_down_votes = if p1 == nil or p1.total_down_votes == nil then nil else p1.total_down_votes,
		is_voice_supported = if p1 == nil or p1.is_voice_supported == nil then nil else p1.is_voice_supported,
		is_camera_supported = if p1 == nil or p1.is_camera_supported == nil then nil else p1.is_camera_supported,
		localized_fiat_price = if p1 == nil or p1.localized_fiat_price == nil then nil else p1.localized_fiat_price,
		genre_l1 = if p1 == nil or p1.genre_l1 == nil then nil else p1.genre_l1,
		genre_l2 = if p1 == nil or p1.genre_l2 == nil then nil else p1.genre_l2,
		maximum_server_size = if p1 == nil or p1.maximum_server_size == nil then nil else p1.maximum_server_size,
		created_date = if p1 == nil or p1.created_date == nil then nil else p1.created_date,
		updated_date = if p1 == nil or p1.updated_date == nil then nil else p1.updated_date,
		favorite_count = if p1 == nil or p1.favorite_count == nil then nil else p1.favorite_count,
		total_visits = if p1 == nil or p1.total_visits == nil then nil else p1.total_visits,
		canonical_url_path = if p1 == nil or p1.canonical_url_path == nil then nil else p1.canonical_url_path,
		game_minimum_age = if p1 == nil or p1.game_minimum_age == nil then nil else p1.game_minimum_age,
		game_age_display_name = if p1 == nil or p1.game_age_display_name == nil then nil else p1.game_age_display_name,
		content_maturity = if p1 == nil or p1.content_maturity == nil then nil else p1.content_maturity,
		is_officially_licensed = if p1 == nil or p1.is_officially_licensed == nil then nil else p1.is_officially_licensed,
		refund_policy_text = if p1 == nil or p1.refund_policy_text == nil then nil else p1.refund_policy_text,
		refund_article_id = if p1 == nil or p1.refund_article_id == nil then nil else p1.refund_article_id,
		preview_video_id = if p1 == nil or p1.preview_video_id == nil then nil else p1.preview_video_id,
		creation_source = if p1 == nil or p1.creation_source == nil then nil else p1.creation_source,
		promotional_text = if p1 == nil or p1.promotional_text == nil then nil else p1.promotional_text,
		moment_video_asset_id = if p1 == nil or p1.moment_video_asset_id == nil then nil else p1.moment_video_asset_id,
		is_community_licensed = if p1 == nil or p1.is_community_licensed == nil then nil else p1.is_community_licensed,
		summary = if p1 == nil or p1.summary == nil then nil else p1.summary,
		tags = if p1 == nil or p1.tags == nil then {} else p1.tags,
		rating_authority = if p1 == nil or p1.rating_authority == nil then nil else p1.rating_authority,
		age_rating_display_text = if p1 == nil or p1.age_rating_display_text == nil then nil else p1.age_rating_display_text,
		rating_minimized_icon_content_id = if p1 == nil or p1.rating_minimized_icon_content_id == nil then nil else p1.rating_minimized_icon_content_id,
		rating_descriptors = if p1 == nil or p1.rating_descriptors == nil then {} else p1.rating_descriptors,
		interactive_elements = if p1 == nil or p1.interactive_elements == nil then {} else p1.interactive_elements,
		rating_full_icon_content_id = if p1 == nil or p1.rating_full_icon_content_id == nil then nil else p1.rating_full_icon_content_id,
		rating_minimized_icon_aspect_ratio = if p1 == nil or p1.rating_minimized_icon_aspect_ratio == nil then nil else p1.rating_minimized_icon_aspect_ratio,
		rating_full_icon_aspect_ratio = if p1 == nil or p1.rating_full_icon_aspect_ratio == nil then nil else p1.rating_full_icon_aspect_ratio
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.id ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, self.id)
	end
	if self.name ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.name)
	end
	if self.description ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.description)
	end
	if self.root_place_id ~= nil then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult5, WriteTagResult2_4, self.root_place_id)
	end
	if self.creator_type ~= nil then
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult7, WriteTagResult2_6, self.creator_type)
	end
	if self.creator_id ~= nil then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult8, WriteTagResult2_7, self.creator_id)
	end
	if self.player_count ~= nil then
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult9, WriteTagResult2_8, self.player_count)
	end
	if self.total_up_votes ~= nil then
		local WriteTagResult10, WriteTagResult2_9 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult10, WriteTagResult2_9, self.total_up_votes)
	end
	if self.total_down_votes ~= nil then
		local WriteTagResult11, WriteTagResult2_10 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult11, WriteTagResult2_10, self.total_down_votes)
	end
	if self.is_voice_supported ~= nil then
		local WriteTagResult12, WriteTagResult2_11 = ProtoModule.writeTag(Buf, Count, 10, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult12, WriteTagResult2_11, if self.is_voice_supported then 1 else 0)
	end
	if self.is_camera_supported ~= nil then
		local WriteTagResult14, WriteTagResult2_13 = ProtoModule.writeTag(Buf, Count, 11, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult14, WriteTagResult2_13, if self.is_camera_supported then 1 else 0)
	end
	if self.localized_fiat_price ~= nil then
		local WriteTagResult15, WriteTagResult2_14 = ProtoModule.writeTag(Buf, Count, 12, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult15, WriteTagResult2_14, self.localized_fiat_price)
	end
	if self.genre_l1 ~= nil then
		local WriteTagResult17, WriteTagResult2_16 = ProtoModule.writeTag(Buf, Count, 13, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult17, WriteTagResult2_16, self.genre_l1)
	end
	if self.genre_l2 ~= nil then
		local WriteTagResult18, WriteTagResult2_17 = ProtoModule.writeTag(Buf, Count, 14, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult18, WriteTagResult2_17, self.genre_l2)
	end
	if self.maximum_server_size ~= nil then
		local WriteTagResult19, WriteTagResult2_18 = ProtoModule.writeTag(Buf, Count, 15, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult19, WriteTagResult2_18, self.maximum_server_size)
	end
	if self.created_date ~= nil then
		local WriteTagResult20, WriteTagResult2_19 = ProtoModule.writeTag(Buf, Count, 16, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult20, WriteTagResult2_19, self.created_date)
	end
	if self.updated_date ~= nil then
		local WriteTagResult22, WriteTagResult2_21 = ProtoModule.writeTag(Buf, Count, 17, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult22, WriteTagResult2_21, self.updated_date)
	end
	if self.favorite_count ~= nil then
		local WriteTagResult23, WriteTagResult2_22 = ProtoModule.writeTag(Buf, Count, 18, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult23, WriteTagResult2_22, self.favorite_count)
	end
	if self.total_visits ~= nil then
		local WriteTagResult24, WriteTagResult2_23 = ProtoModule.writeTag(Buf, Count, 19, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult24, WriteTagResult2_23, self.total_visits)
	end
	if self.canonical_url_path ~= nil then
		local WriteTagResult25, WriteTagResult2_24 = ProtoModule.writeTag(Buf, Count, 20, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult25, WriteTagResult2_24, self.canonical_url_path)
	end
	if self.game_minimum_age ~= nil then
		local WriteTagResult26, WriteTagResult2_25 = ProtoModule.writeTag(Buf, Count, 21, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult26, WriteTagResult2_25, self.game_minimum_age)
	end
	if self.game_age_display_name ~= nil then
		local WriteTagResult27, WriteTagResult2_26 = ProtoModule.writeTag(Buf, Count, 22, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult27, WriteTagResult2_26, self.game_age_display_name)
	end
	if self.content_maturity ~= nil then
		local WriteTagResult13, WriteTagResult2_12 = ProtoModule.writeTag(Buf, Count, 23, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult13, WriteTagResult2_12, self.content_maturity)
	end
	if self.is_officially_licensed ~= nil then
		local WriteTagResult28, WriteTagResult2_27 = ProtoModule.writeTag(Buf, Count, 24, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult28, WriteTagResult2_27, if self.is_officially_licensed then 1 else 0)
	end
	if self.refund_policy_text ~= nil then
		local WriteTagResult16, WriteTagResult2_15 = ProtoModule.writeTag(Buf, Count, 25, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult16, WriteTagResult2_15, self.refund_policy_text)
	end
	if self.refund_article_id ~= nil then
		local WriteTagResult30, WriteTagResult2_29 = ProtoModule.writeTag(Buf, Count, 26, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult30, WriteTagResult2_29, self.refund_article_id)
	end
	if self.preview_video_id ~= nil then
		local WriteTagResult32, WriteTagResult2_31 = ProtoModule.writeTag(Buf, Count, 27, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult32, WriteTagResult2_31, self.preview_video_id)
	end
	if self.creation_source ~= nil then
		local WriteTagResult33, WriteTagResult2_32 = ProtoModule.writeTag(Buf, Count, 28, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult33, WriteTagResult2_32, self.creation_source)
	end
	if self.promotional_text ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 29, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.promotional_text)
	end
	if self.moment_video_asset_id ~= nil then
		local WriteTagResult34, WriteTagResult2_33 = ProtoModule.writeTag(Buf, Count, 30, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult34, WriteTagResult2_33, self.moment_video_asset_id)
	end
	if self.is_community_licensed ~= nil then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 31, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult6, WriteTagResult2_5, if self.is_community_licensed then 1 else 0)
	end
	if self.summary ~= nil then
		local WriteTagResult35, WriteTagResult2_34 = ProtoModule.writeTag(Buf, Count, 32, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult35, WriteTagResult2_34, self.summary)
	end
	if self.tags ~= nil and #self.tags > 0 then
		for _, Tag in self.tags do
			local WriteTagResult36, WriteTagResult2_35 = ProtoModule.writeTag(Buf, Count, 33, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult36, WriteTagResult2_35, Tag)
		end
	end
	if self.rating_authority ~= nil then
		local WriteTagResult37, WriteTagResult2_36 = ProtoModule.writeTag(Buf, Count, 34, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult37, WriteTagResult2_36, self.rating_authority)
	end
	if self.age_rating_display_text ~= nil then
		local WriteTagResult38, WriteTagResult2_37 = ProtoModule.writeTag(Buf, Count, 35, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult38, WriteTagResult2_37, self.age_rating_display_text)
	end
	if self.rating_minimized_icon_content_id ~= nil then
		local WriteTagResult29, WriteTagResult2_28 = ProtoModule.writeTag(Buf, Count, 36, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult29, WriteTagResult2_28, self.rating_minimized_icon_content_id)
	end
	if self.rating_descriptors ~= nil and #self.rating_descriptors > 0 then
		for _, RatingDescriptor in self.rating_descriptors do
			local WriteTagResult31, WriteTagResult2_30 = ProtoModule.writeTag(Buf, Count, 37, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult31, WriteTagResult2_30, RatingDescriptor)
		end
	end
	if self.interactive_elements ~= nil and #self.interactive_elements > 0 then
		for _, InteractiveElement in self.interactive_elements do
			local WriteTagResult21, WriteTagResult2_20 = ProtoModule.writeTag(Buf, Count, 38, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeString(WriteTagResult21, WriteTagResult2_20, InteractiveElement)
		end
	end
	if self.rating_full_icon_content_id ~= nil then
		local WriteTagResult39, WriteTagResult2_38 = ProtoModule.writeTag(Buf, Count, 39, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult39, WriteTagResult2_38, self.rating_full_icon_content_id)
	end
	if self.rating_minimized_icon_aspect_ratio ~= nil then
		local WriteTagResult40, WriteTagResult2_39 = ProtoModule.writeTag(Buf, Count, 40, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult40, WriteTagResult2_39, self.rating_minimized_icon_aspect_ratio)
	end
	if self.rating_full_icon_aspect_ratio ~= nil then
		local WriteTagResult41, WriteTagResult2_40 = ProtoModule.writeTag(Buf, Count, 41, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult41, WriteTagResult2_40, self.rating_full_icon_aspect_ratio)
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
			if Tag == 1 then
				NewModule.id, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 4 then
				NewModule.root_place_id, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 6 then
				NewModule.creator_id, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 7 then
				NewModule.player_count, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 8 then
				NewModule.total_up_votes, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 9 then
				NewModule.total_down_votes, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 10 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_voice_supported = VarInt ~= 0
			elseif Tag == 11 then
				local VarInt1
				VarInt1, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_camera_supported = VarInt1 ~= 0
			elseif Tag == 15 then
				NewModule.maximum_server_size, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 18 then
				NewModule.favorite_count, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 19 then
				NewModule.total_visits, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 21 then
				NewModule.game_minimum_age, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 24 then
				local VarInt2
				VarInt2, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_officially_licensed = VarInt2 ~= 0
			elseif Tag == 27 then
				NewModule.preview_video_id, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 30 then
				NewModule.moment_video_asset_id, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 31 then
				local VarInt3
				VarInt3, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_community_licensed = VarInt3 ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.name = buffer.tostring(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer2)
			elseif Tag == 5 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creator_type = buffer.tostring(Buffer3)
			elseif Tag == 12 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.localized_fiat_price = buffer.tostring(Buffer4)
			elseif Tag == 13 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.genre_l1 = buffer.tostring(Buffer5)
			elseif Tag == 14 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.genre_l2 = buffer.tostring(Buffer6)
			elseif Tag == 16 then
				local Buffer7
				Buffer7, A = ProtoModule.readBuffer(Buf, A)
				NewModule.created_date = buffer.tostring(Buffer7)
			elseif Tag == 17 then
				local Buffer9
				Buffer9, A = ProtoModule.readBuffer(Buf, A)
				NewModule.updated_date = buffer.tostring(Buffer9)
			elseif Tag == 20 then
				local Buffer10
				Buffer10, A = ProtoModule.readBuffer(Buf, A)
				NewModule.canonical_url_path = buffer.tostring(Buffer10)
			elseif Tag == 22 then
				local Buffer11
				Buffer11, A = ProtoModule.readBuffer(Buf, A)
				NewModule.game_age_display_name = buffer.tostring(Buffer11)
			elseif Tag == 23 then
				local Buffer12
				Buffer12, A = ProtoModule.readBuffer(Buf, A)
				NewModule.content_maturity = buffer.tostring(Buffer12)
			elseif Tag == 25 then
				local Buffer13
				Buffer13, A = ProtoModule.readBuffer(Buf, A)
				NewModule.refund_policy_text = buffer.tostring(Buffer13)
			elseif Tag == 26 then
				local Buffer14
				Buffer14, A = ProtoModule.readBuffer(Buf, A)
				NewModule.refund_article_id = buffer.tostring(Buffer14)
			elseif Tag == 28 then
				local Buffer15
				Buffer15, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creation_source = buffer.tostring(Buffer15)
			elseif Tag == 29 then
				local Buffer16
				Buffer16, A = ProtoModule.readBuffer(Buf, A)
				NewModule.promotional_text = buffer.tostring(Buffer16)
			elseif Tag == 32 then
				local Buffer17
				Buffer17, A = ProtoModule.readBuffer(Buf, A)
				NewModule.summary = buffer.tostring(Buffer17)
			elseif Tag == 33 then
				local Buffer18
				Buffer18, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.tags, buffer.tostring(Buffer18))
			elseif Tag == 34 then
				local Buffer19
				Buffer19, A = ProtoModule.readBuffer(Buf, A)
				NewModule.rating_authority = buffer.tostring(Buffer19)
			elseif Tag == 35 then
				local Buffer20
				Buffer20, A = ProtoModule.readBuffer(Buf, A)
				NewModule.age_rating_display_text = buffer.tostring(Buffer20)
			elseif Tag == 36 then
				local Buffer21
				Buffer21, A = ProtoModule.readBuffer(Buf, A)
				NewModule.rating_minimized_icon_content_id = buffer.tostring(Buffer21)
			elseif Tag == 37 then
				local Buffer22
				Buffer22, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.rating_descriptors, buffer.tostring(Buffer22))
			elseif Tag == 38 then
				local Buffer8
				Buffer8, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.interactive_elements, buffer.tostring(Buffer8))
			elseif Tag == 39 then
				local Buffer23
				Buffer23, A = ProtoModule.readBuffer(Buf, A)
				NewModule.rating_full_icon_content_id = buffer.tostring(Buffer23)
			else
				local VarInt4, VarInt2_1 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2_1 + VarInt4
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			if Tag == 40 then
				NewModule.rating_minimized_icon_aspect_ratio, A = ProtoModule.readFloat(Buf, A)
			elseif Tag == 41 then
				NewModule.rating_full_icon_aspect_ratio, A = ProtoModule.readFloat(Buf, A)
			else
				local _
				_, A = ProtoModule.readFixed32(Buf, A)
			end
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
	-- upvalues: ProtoModule (copy)
	local T = {}
	
	if self.id ~= nil then
		T.id = self.id
	end
	if self.name ~= nil then
		T.name = self.name
	end
	if self.description ~= nil then
		T.description = self.description
	end
	if self.root_place_id ~= nil then
		T.rootPlaceId = self.root_place_id
	end
	if self.creator_type ~= nil then
		T.creatorType = self.creator_type
	end
	if self.creator_id ~= nil then
		T.creatorId = self.creator_id
	end
	if self.player_count ~= nil then
		T.playerCount = self.player_count
	end
	if self.total_up_votes ~= nil then
		T.totalUpVotes = self.total_up_votes
	end
	if self.total_down_votes ~= nil then
		T.totalDownVotes = self.total_down_votes
	end
	if self.is_voice_supported ~= nil then
		T.isVoiceSupported = self.is_voice_supported
	end
	if self.is_camera_supported ~= nil then
		T.isCameraSupported = self.is_camera_supported
	end
	if self.localized_fiat_price ~= nil then
		T.localizedFiatPrice = self.localized_fiat_price
	end
	if self.genre_l1 ~= nil then
		T.genreL1 = self.genre_l1
	end
	if self.genre_l2 ~= nil then
		T.genreL2 = self.genre_l2
	end
	if self.maximum_server_size ~= nil then
		T.maximumServerSize = self.maximum_server_size
	end
	if self.created_date ~= nil then
		T.createdDate = self.created_date
	end
	if self.updated_date ~= nil then
		T.updatedDate = self.updated_date
	end
	if self.favorite_count ~= nil then
		T.favoriteCount = self.favorite_count
	end
	if self.total_visits ~= nil then
		T.totalVisits = self.total_visits
	end
	if self.canonical_url_path ~= nil then
		T.canonicalUrlPath = self.canonical_url_path
	end
	if self.game_minimum_age ~= nil then
		T.gameMinimumAge = self.game_minimum_age
	end
	if self.game_age_display_name ~= nil then
		T.gameAgeDisplayName = self.game_age_display_name
	end
	if self.content_maturity ~= nil then
		T.contentMaturity = self.content_maturity
	end
	if self.is_officially_licensed ~= nil then
		T.isOfficiallyLicensed = self.is_officially_licensed
	end
	if self.refund_policy_text ~= nil then
		T.refundPolicyText = self.refund_policy_text
	end
	if self.refund_article_id ~= nil then
		T.refundArticleId = self.refund_article_id
	end
	if self.preview_video_id ~= nil then
		T.previewVideoId = self.preview_video_id
	end
	if self.creation_source ~= nil then
		T.creationSource = self.creation_source
	end
	if self.promotional_text ~= nil then
		T.promotionalText = self.promotional_text
	end
	if self.moment_video_asset_id ~= nil then
		T.momentVideoAssetId = self.moment_video_asset_id
	end
	if self.is_community_licensed ~= nil then
		T.isCommunityLicensed = self.is_community_licensed
	end
	if self.summary ~= nil then
		T.summary = self.summary
	end
	if self.tags ~= nil and #self.tags > 0 then
		local Tags = {}
		
		for _, Tag in self.tags do
			table.insert(Tags, Tag)
		end
		T.tags = Tags
	end
	if self.rating_authority ~= nil then
		T.ratingAuthority = self.rating_authority
	end
	if self.age_rating_display_text ~= nil then
		T.ageRatingDisplayText = self.age_rating_display_text
	end
	if self.rating_minimized_icon_content_id ~= nil then
		T.ratingMinimizedIconContentId = self.rating_minimized_icon_content_id
	end
	if self.rating_descriptors ~= nil and #self.rating_descriptors > 0 then
		local RatingDescriptors = {}
		
		for _, RatingDescriptor in self.rating_descriptors do
			table.insert(RatingDescriptors, RatingDescriptor)
		end
		T.ratingDescriptors = RatingDescriptors
	end
	if self.interactive_elements ~= nil and #self.interactive_elements > 0 then
		local InteractiveElements = {}
		
		for _, InteractiveElement in self.interactive_elements do
			table.insert(InteractiveElements, InteractiveElement)
		end
		T.interactiveElements = InteractiveElements
	end
	if self.rating_full_icon_content_id ~= nil then
		T.ratingFullIconContentId = self.rating_full_icon_content_id
	end
	if self.rating_minimized_icon_aspect_ratio ~= nil then
		T.ratingMinimizedIconAspectRatio = ProtoModule.json.serializeNumber(self.rating_minimized_icon_aspect_ratio)
	end
	if self.rating_full_icon_aspect_ratio ~= nil then
		T.ratingFullIconAspectRatio = ProtoModule.json.serializeNumber(self.rating_full_icon_aspect_ratio)
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), ProtoModule (copy)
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
	if self.root_place_id ~= nil then
		NewModule.root_place_id = self.root_place_id
	end
	if self.rootPlaceId ~= nil then
		NewModule.root_place_id = self.rootPlaceId
	end
	if self.creator_type ~= nil then
		NewModule.creator_type = self.creator_type
	end
	if self.creatorType ~= nil then
		NewModule.creator_type = self.creatorType
	end
	if self.creator_id ~= nil then
		NewModule.creator_id = self.creator_id
	end
	if self.creatorId ~= nil then
		NewModule.creator_id = self.creatorId
	end
	if self.player_count ~= nil then
		NewModule.player_count = self.player_count
	end
	if self.playerCount ~= nil then
		NewModule.player_count = self.playerCount
	end
	if self.total_up_votes ~= nil then
		NewModule.total_up_votes = self.total_up_votes
	end
	if self.totalUpVotes ~= nil then
		NewModule.total_up_votes = self.totalUpVotes
	end
	if self.total_down_votes ~= nil then
		NewModule.total_down_votes = self.total_down_votes
	end
	if self.totalDownVotes ~= nil then
		NewModule.total_down_votes = self.totalDownVotes
	end
	if self.is_voice_supported ~= nil then
		NewModule.is_voice_supported = self.is_voice_supported
	end
	if self.isVoiceSupported ~= nil then
		NewModule.is_voice_supported = self.isVoiceSupported
	end
	if self.is_camera_supported ~= nil then
		NewModule.is_camera_supported = self.is_camera_supported
	end
	if self.isCameraSupported ~= nil then
		NewModule.is_camera_supported = self.isCameraSupported
	end
	if self.localized_fiat_price ~= nil then
		NewModule.localized_fiat_price = self.localized_fiat_price
	end
	if self.localizedFiatPrice ~= nil then
		NewModule.localized_fiat_price = self.localizedFiatPrice
	end
	if self.genre_l1 ~= nil then
		NewModule.genre_l1 = self.genre_l1
	end
	if self.genreL1 ~= nil then
		NewModule.genre_l1 = self.genreL1
	end
	if self.genre_l2 ~= nil then
		NewModule.genre_l2 = self.genre_l2
	end
	if self.genreL2 ~= nil then
		NewModule.genre_l2 = self.genreL2
	end
	if self.maximum_server_size ~= nil then
		NewModule.maximum_server_size = self.maximum_server_size
	end
	if self.maximumServerSize ~= nil then
		NewModule.maximum_server_size = self.maximumServerSize
	end
	if self.created_date ~= nil then
		NewModule.created_date = self.created_date
	end
	if self.createdDate ~= nil then
		NewModule.created_date = self.createdDate
	end
	if self.updated_date ~= nil then
		NewModule.updated_date = self.updated_date
	end
	if self.updatedDate ~= nil then
		NewModule.updated_date = self.updatedDate
	end
	if self.favorite_count ~= nil then
		NewModule.favorite_count = self.favorite_count
	end
	if self.favoriteCount ~= nil then
		NewModule.favorite_count = self.favoriteCount
	end
	if self.total_visits ~= nil then
		NewModule.total_visits = self.total_visits
	end
	if self.totalVisits ~= nil then
		NewModule.total_visits = self.totalVisits
	end
	if self.canonical_url_path ~= nil then
		NewModule.canonical_url_path = self.canonical_url_path
	end
	if self.canonicalUrlPath ~= nil then
		NewModule.canonical_url_path = self.canonicalUrlPath
	end
	if self.game_minimum_age ~= nil then
		NewModule.game_minimum_age = self.game_minimum_age
	end
	if self.gameMinimumAge ~= nil then
		NewModule.game_minimum_age = self.gameMinimumAge
	end
	if self.game_age_display_name ~= nil then
		NewModule.game_age_display_name = self.game_age_display_name
	end
	if self.gameAgeDisplayName ~= nil then
		NewModule.game_age_display_name = self.gameAgeDisplayName
	end
	if self.content_maturity ~= nil then
		NewModule.content_maturity = self.content_maturity
	end
	if self.contentMaturity ~= nil then
		NewModule.content_maturity = self.contentMaturity
	end
	if self.is_officially_licensed ~= nil then
		NewModule.is_officially_licensed = self.is_officially_licensed
	end
	if self.isOfficiallyLicensed ~= nil then
		NewModule.is_officially_licensed = self.isOfficiallyLicensed
	end
	if self.refund_policy_text ~= nil then
		NewModule.refund_policy_text = self.refund_policy_text
	end
	if self.refundPolicyText ~= nil then
		NewModule.refund_policy_text = self.refundPolicyText
	end
	if self.refund_article_id ~= nil then
		NewModule.refund_article_id = self.refund_article_id
	end
	if self.refundArticleId ~= nil then
		NewModule.refund_article_id = self.refundArticleId
	end
	if self.preview_video_id ~= nil then
		NewModule.preview_video_id = self.preview_video_id
	end
	if self.previewVideoId ~= nil then
		NewModule.preview_video_id = self.previewVideoId
	end
	if self.creation_source ~= nil then
		NewModule.creation_source = self.creation_source
	end
	if self.creationSource ~= nil then
		NewModule.creation_source = self.creationSource
	end
	if self.promotional_text ~= nil then
		NewModule.promotional_text = self.promotional_text
	end
	if self.promotionalText ~= nil then
		NewModule.promotional_text = self.promotionalText
	end
	if self.moment_video_asset_id ~= nil then
		NewModule.moment_video_asset_id = self.moment_video_asset_id
	end
	if self.momentVideoAssetId ~= nil then
		NewModule.moment_video_asset_id = self.momentVideoAssetId
	end
	if self.is_community_licensed ~= nil then
		NewModule.is_community_licensed = self.is_community_licensed
	end
	if self.isCommunityLicensed ~= nil then
		NewModule.is_community_licensed = self.isCommunityLicensed
	end
	if self.summary ~= nil then
		NewModule.summary = self.summary
	end
	if self.tags ~= nil then
		local Tags = {}
		
		for _, Tag in self.tags do
			table.insert(Tags, Tag)
		end
		NewModule.tags = Tags
	end
	if self.rating_authority ~= nil then
		NewModule.rating_authority = self.rating_authority
	end
	if self.ratingAuthority ~= nil then
		NewModule.rating_authority = self.ratingAuthority
	end
	if self.age_rating_display_text ~= nil then
		NewModule.age_rating_display_text = self.age_rating_display_text
	end
	if self.ageRatingDisplayText ~= nil then
		NewModule.age_rating_display_text = self.ageRatingDisplayText
	end
	if self.rating_minimized_icon_content_id ~= nil then
		NewModule.rating_minimized_icon_content_id = self.rating_minimized_icon_content_id
	end
	if self.ratingMinimizedIconContentId ~= nil then
		NewModule.rating_minimized_icon_content_id = self.ratingMinimizedIconContentId
	end
	if self.rating_descriptors ~= nil then
		local Rating_descriptors = {}
		
		for _, RatingDescriptor in self.rating_descriptors do
			table.insert(Rating_descriptors, RatingDescriptor)
		end
		NewModule.rating_descriptors = Rating_descriptors
	end
	if self.ratingDescriptors ~= nil then
		local Rating_descriptors = {}
		
		for _, RatingDescriptor1 in self.ratingDescriptors do
			table.insert(Rating_descriptors, RatingDescriptor1)
		end
		NewModule.rating_descriptors = Rating_descriptors
	end
	if self.interactive_elements ~= nil then
		local Interactive_elements = {}
		
		for _, InteractiveElement in self.interactive_elements do
			table.insert(Interactive_elements, InteractiveElement)
		end
		NewModule.interactive_elements = Interactive_elements
	end
	if self.interactiveElements ~= nil then
		local Interactive_elements = {}
		
		for _, InteractiveElement1 in self.interactiveElements do
			table.insert(Interactive_elements, InteractiveElement1)
		end
		NewModule.interactive_elements = Interactive_elements
	end
	if self.rating_full_icon_content_id ~= nil then
		NewModule.rating_full_icon_content_id = self.rating_full_icon_content_id
	end
	if self.ratingFullIconContentId ~= nil then
		NewModule.rating_full_icon_content_id = self.ratingFullIconContentId
	end
	if self.rating_minimized_icon_aspect_ratio ~= nil then
		NewModule.rating_minimized_icon_aspect_ratio = ProtoModule.json.deserializeNumber(self.rating_minimized_icon_aspect_ratio)
	end
	if self.ratingMinimizedIconAspectRatio ~= nil then
		NewModule.rating_minimized_icon_aspect_ratio = ProtoModule.json.deserializeNumber(self.ratingMinimizedIconAspectRatio)
	end
	if self.rating_full_icon_aspect_ratio ~= nil then
		NewModule.rating_full_icon_aspect_ratio = ProtoModule.json.deserializeNumber(self.rating_full_icon_aspect_ratio)
	end
	if self.ratingFullIconAspectRatio ~= nil then
		NewModule.rating_full_icon_aspect_ratio = ProtoModule.json.deserializeNumber(self.ratingFullIconAspectRatio)
	end
	return NewModule
end

Module.descriptor = {
	name = "UniverseData",
	fullName = "roblox.apppageplatform.shared.v1beta1.UniverseData"
}
local Data = { UniverseData = Module }
TypeRegistryModule.default:register(Data.UniverseData)

return { UniverseData = Data.UniverseData }