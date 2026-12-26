-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.6ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local BackgroundLayerModule = require(script.Parent.background_layer)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then "" else p1.id,
		type = if p1 == nil or p1.type == nil then "" else p1.type,
		encrypted_ad_tracking_data = if p1 == nil or p1.encrypted_ad_tracking_data == nil then nil else p1.encrypted_ad_tracking_data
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
	if self.type ~= nil and self.type ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.type)
	end
	if self.encrypted_ad_tracking_data ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.encrypted_ad_tracking_data)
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
				NewModule.id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.type = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.encrypted_ad_tracking_data = buffer.tostring(Buffer3)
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
	
	if self.id ~= nil and self.id ~= "" then
		T.id = self.id
	end
	if self.type ~= nil and self.type ~= "" then
		T.type = self.type
	end
	if self.encrypted_ad_tracking_data ~= nil then
		T.encryptedAdTrackingData = self.encrypted_ad_tracking_data
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.type ~= nil then
		NewModule.type = self.type
	end
	if self.encrypted_ad_tracking_data ~= nil then
		NewModule.encrypted_ad_tracking_data = self.encrypted_ad_tracking_data
	end
	if self.encryptedAdTrackingData ~= nil then
		NewModule.encrypted_ad_tracking_data = self.encryptedAdTrackingData
	end
	return NewModule
end

Module.descriptor = {
	name = "CatalogSortContentData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortContentData"
}
local Data = { CatalogSortContentData = Module }
TypeRegistryModule.default:register(Data.CatalogSortContentData)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		content_type = if p1 == nil or p1.content_type == nil then "" else p1.content_type
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.content_type ~= nil and self.content_type ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.content_type)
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
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.content_type = buffer.tostring(Buffer1)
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
	
	if self.content_type ~= nil and self.content_type ~= "" then
		T.contentType = self.content_type
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new()
	
	if self.content_type ~= nil then
		NewModule.content_type = self.content_type
	end
	if self.contentType ~= nil then
		NewModule.content_type = self.contentType
	end
	return NewModule
end

Module1.descriptor = {
	name = "CatalogSortCardItemFooter",
	fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortCardItemFooter"
}
Data.CatalogSortCardItemFooter = Module1
TypeRegistryModule.default:register(Data.CatalogSortCardItemFooter)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		thumbnail_aspect_ratio = if p1 == nil or p1.thumbnail_aspect_ratio == nil then "" else p1.thumbnail_aspect_ratio,
		background_layers = if p1 == nil or p1.background_layers == nil then {} else p1.background_layers
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.thumbnail_aspect_ratio ~= nil and self.thumbnail_aspect_ratio ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.thumbnail_aspect_ratio)
	end
	if self.background_layers ~= nil and #self.background_layers > 0 then
		for _, BackgroundLayer in self.background_layers do
			local EncodeResult = BackgroundLayer:encode()
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module2.decode(Buf)
	-- upvalues: Module2 (copy), ProtoModule (copy), BackgroundLayerModule (copy)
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
				NewModule.thumbnail_aspect_ratio = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.background_layers, BackgroundLayerModule.BackgroundLayer.decode(Buffer2))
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
	
	if self.thumbnail_aspect_ratio ~= nil and self.thumbnail_aspect_ratio ~= "" then
		T.thumbnailAspectRatio = self.thumbnail_aspect_ratio
	end
	if self.background_layers ~= nil and #self.background_layers > 0 then
		local BackgroundLayers = {}
		
		for _, BackgroundLayer in self.background_layers do
			table.insert(BackgroundLayers, BackgroundLayer:jsonEncode())
		end
		T.backgroundLayers = BackgroundLayers
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy), BackgroundLayerModule (copy)
	local NewModule = Module2.new()
	
	if self.thumbnail_aspect_ratio ~= nil then
		NewModule.thumbnail_aspect_ratio = self.thumbnail_aspect_ratio
	end
	if self.thumbnailAspectRatio ~= nil then
		NewModule.thumbnail_aspect_ratio = self.thumbnailAspectRatio
	end
	if self.background_layers ~= nil then
		local Background_layers = {}
		
		for _, BackgroundLayer in self.background_layers do
			table.insert(Background_layers, BackgroundLayerModule.BackgroundLayer.jsonDecode(BackgroundLayer))
		end
		NewModule.background_layers = Background_layers
	end
	if self.backgroundLayers ~= nil then
		local Background_layers = {}
		
		for _, BackgroundLayer1 in self.backgroundLayers do
			table.insert(Background_layers, BackgroundLayerModule.BackgroundLayer.jsonDecode(BackgroundLayer1))
		end
		NewModule.background_layers = Background_layers
	end
	return NewModule
end

Module2.descriptor = {
	name = "CatalogSortCardStyle",
	fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortCardStyle"
}
Data.CatalogSortCardStyle = Module2
TypeRegistryModule.default:register(Data.CatalogSortCardStyle)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		id = if p1 == nil or p1.id == nil then "" else p1.id,
		type = if p1 == nil or p1.type == nil then "" else p1.type,
		hydration_priority = if p1 == nil or p1.hydration_priority == nil then 0 else p1.hydration_priority,
		hydration_count = if p1 == nil or p1.hydration_count == nil then 0 else p1.hydration_count,
		content = if p1 == nil or p1.content == nil then {} else p1.content,
		preview_columns = if p1 == nil or p1.preview_columns == nil then 0 else p1.preview_columns,
		title = if p1 == nil or p1.title == nil then "" else p1.title,
		description = if p1 == nil or p1.description == nil then "" else p1.description,
		card_style = if p1 == nil or p1.card_style == nil then nil else p1.card_style,
		card_footers = if p1 == nil or p1.card_footers == nil then {} else p1.card_footers,
		tag_id = if p1 == nil or p1.tag_id == nil then "" else p1.tag_id,
		preview_columns_by_screen_size = if p1 == nil or p1.preview_columns_by_screen_size == nil then {} else p1.preview_columns_by_screen_size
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
	if self.type ~= nil and self.type ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.type)
	end
	if self.hydration_priority ~= nil and self.hydration_priority ~= 0 then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult3, WriteTagResult2_2, self.hydration_priority)
	end
	if self.hydration_count ~= nil and self.hydration_count ~= 0 then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, self.hydration_count)
	end
	if self.content ~= nil and #self.content > 0 then
		for _, Value in self.content do
			local EncodeResult = Value:encode()
			local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult5, WriteTagResult2_4, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.preview_columns ~= nil and self.preview_columns ~= 0 then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult6, WriteTagResult2_5, self.preview_columns)
	end
	if self.title ~= nil and self.title ~= "" then
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult7, WriteTagResult2_6, self.title)
	end
	if self.description ~= nil and self.description ~= "" then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult8, WriteTagResult2_7, self.description)
	end
	if self.card_style ~= nil then
		local EncodeResult = self.card_style:encode()
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult9, WriteTagResult2_8, EncodeResult, buffer.len(EncodeResult))
	end
	if self.card_footers ~= nil and #self.card_footers > 0 then
		for _, CardFooter in self.card_footers do
			local EncodeResult = CardFooter:encode()
			local WriteTagResult10, WriteTagResult2_9 = ProtoModule.writeTag(Buf, Count, 10, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult10, WriteTagResult2_9, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.tag_id ~= nil and self.tag_id ~= "" then
		local WriteTagResult11, WriteTagResult2_10 = ProtoModule.writeTag(Buf, Count, 11, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult11, WriteTagResult2_10, self.tag_id)
	end
	if self.preview_columns_by_screen_size ~= nil and next(self.preview_columns_by_screen_size) ~= nil then
		for i, Value1 in self.preview_columns_by_screen_size do
			local WriteTagResult12, WriteTagResult2_11 = ProtoModule.writeTag(buffer.create(0), 0, 1, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult, WriteStringResult2 = ProtoModule.writeString(WriteTagResult12, WriteTagResult2_11, i)
			local WriteTagResult13, WriteTagResult2_12 = ProtoModule.writeTag(WriteStringResult, WriteStringResult2, 2, ProtoModule.wireTypes.varint)
			local WriteVarIntResult, WriteVarIntResult2 = ProtoModule.writeVarInt(WriteTagResult13, WriteTagResult2_12, Value1)
			local WriteTagResult14, WriteTagResult2_13 = ProtoModule.writeTag(Buf, Count, 12, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult14, WriteTagResult2_13, WriteVarIntResult, WriteVarIntResult2)
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module3.decode(Buf)
	-- upvalues: Module3 (copy), ProtoModule (copy), Data (copy)
	local NewModule = Module3.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 3 then
				NewModule.hydration_priority, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 4 then
				NewModule.hydration_count, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 6 then
				NewModule.preview_columns, A = ProtoModule.readVarIntI64(Buf, A)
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
				NewModule.type = buffer.tostring(Buffer2)
			elseif Tag == 5 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.content, Data.CatalogSortContentData.decode(Buffer3))
			elseif Tag == 7 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.title = buffer.tostring(Buffer5)
			elseif Tag == 8 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer6)
			elseif Tag == 9 then
				local Buffer7
				Buffer7, A = ProtoModule.readBuffer(Buf, A)
				NewModule.card_style = Data.CatalogSortCardStyle.decode(Buffer7)
			elseif Tag == 10 then
				local Buffer8
				Buffer8, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.card_footers, Data.CatalogSortCardItemFooter.decode(Buffer8))
			elseif Tag == 11 then
				local Buffer9
				Buffer9, A = ProtoModule.readBuffer(Buf, A)
				NewModule.tag_id = buffer.tostring(Buffer9)
			elseif Tag == 12 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				local DecodeResult = Data.CatalogSortData_PreviewColumnsByScreenSizeEntry.decode(Buffer4)
				NewModule.preview_columns_by_screen_size[DecodeResult.key or ""] = DecodeResult.value or 0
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
	if self.type ~= nil and self.type ~= "" then
		T.type = self.type
	end
	if self.hydration_priority ~= nil and self.hydration_priority ~= 0 then
		T.hydrationPriority = self.hydration_priority
	end
	if self.hydration_count ~= nil and self.hydration_count ~= 0 then
		T.hydrationCount = self.hydration_count
	end
	if self.content ~= nil and #self.content > 0 then
		local Content = {}
		
		for _, Value in self.content do
			table.insert(Content, Value:jsonEncode())
		end
		T.content = Content
	end
	if self.preview_columns ~= nil and self.preview_columns ~= 0 then
		T.previewColumns = self.preview_columns
	end
	if self.title ~= nil and self.title ~= "" then
		T.title = self.title
	end
	if self.description ~= nil and self.description ~= "" then
		T.description = self.description
	end
	if self.card_style ~= nil then
		T.cardStyle = self.card_style:jsonEncode()
	end
	if self.card_footers ~= nil and #self.card_footers > 0 then
		local CardFooters = {}
		
		for _, CardFooter in self.card_footers do
			table.insert(CardFooters, CardFooter:jsonEncode())
		end
		T.cardFooters = CardFooters
	end
	if self.tag_id ~= nil and self.tag_id ~= "" then
		T.tagId = self.tag_id
	end
	if self.preview_columns_by_screen_size ~= nil and next(self.preview_columns_by_screen_size) ~= nil then
		local PreviewColumnsByScreenSize = {}
		
		for i, Value1 in self.preview_columns_by_screen_size do
			PreviewColumnsByScreenSize[i] = Value1
		end
		T.previewColumnsByScreenSize = PreviewColumnsByScreenSize
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy), Data (copy)
	local NewModule = Module3.new()
	
	if self.id ~= nil then
		NewModule.id = self.id
	end
	if self.type ~= nil then
		NewModule.type = self.type
	end
	if self.hydration_priority ~= nil then
		NewModule.hydration_priority = self.hydration_priority
	end
	if self.hydrationPriority ~= nil then
		NewModule.hydration_priority = self.hydrationPriority
	end
	if self.hydration_count ~= nil then
		NewModule.hydration_count = self.hydration_count
	end
	if self.hydrationCount ~= nil then
		NewModule.hydration_count = self.hydrationCount
	end
	if self.content ~= nil then
		local Content = {}
		
		for _, Value in self.content do
			table.insert(Content, Data.CatalogSortContentData.jsonDecode(Value))
		end
		NewModule.content = Content
	end
	if self.preview_columns ~= nil then
		NewModule.preview_columns = self.preview_columns
	end
	if self.previewColumns ~= nil then
		NewModule.preview_columns = self.previewColumns
	end
	if self.title ~= nil then
		NewModule.title = self.title
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.card_style ~= nil then
		NewModule.card_style = Data.CatalogSortCardStyle.jsonDecode(self.card_style)
	end
	if self.cardStyle ~= nil then
		NewModule.card_style = Data.CatalogSortCardStyle.jsonDecode(self.cardStyle)
	end
	if self.card_footers ~= nil then
		local Card_footers = {}
		
		for _, CardFooter in self.card_footers do
			table.insert(Card_footers, Data.CatalogSortCardItemFooter.jsonDecode(CardFooter))
		end
		NewModule.card_footers = Card_footers
	end
	if self.cardFooters ~= nil then
		local Card_footers = {}
		
		for _, CardFooter1 in self.cardFooters do
			table.insert(Card_footers, Data.CatalogSortCardItemFooter.jsonDecode(CardFooter1))
		end
		NewModule.card_footers = Card_footers
	end
	if self.tag_id ~= nil then
		NewModule.tag_id = self.tag_id
	end
	if self.tagId ~= nil then
		NewModule.tag_id = self.tagId
	end
	if self.preview_columns_by_screen_size ~= nil then
		local Preview_columns_by_screen_size = {}
		
		for i, Value1 in self.preview_columns_by_screen_size do
			Preview_columns_by_screen_size[i] = Value1
		end
		NewModule.preview_columns_by_screen_size = Preview_columns_by_screen_size
	end
	if self.previewColumnsByScreenSize ~= nil then
		local Preview_columns_by_screen_size = {}
		
		for i1, Value2 in self.previewColumnsByScreenSize do
			Preview_columns_by_screen_size[i1] = Value2
		end
		NewModule.preview_columns_by_screen_size = Preview_columns_by_screen_size
	end
	return NewModule
end

Module3.descriptor = {
	name = "CatalogSortData",
	fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortData"
}
Data.CatalogSortData = Module3
TypeRegistryModule.default:register(Data.CatalogSortData)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		key = if p1 == nil or p1.key == nil then "" else p1.key,
		value = if p1 == nil or p1.value == nil then 0 else p1.value
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.key ~= nil and self.key ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.key)
	end
	if self.value ~= nil and self.value ~= 0 then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, self.value)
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
			if Tag == 2 then
				NewModule.value, A = ProtoModule.readVarIntI32(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.key = buffer.tostring(Buffer1)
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
	
	if self.key ~= nil and self.key ~= "" then
		T.key = self.key
	end
	if self.value ~= nil and self.value ~= 0 then
		T.value = self.value
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy)
	local NewModule = Module4.new()
	
	if self.key ~= nil then
		NewModule.key = self.key
	end
	if self.value ~= nil then
		NewModule.value = self.value
	end
	return NewModule
end

Module4.descriptor = {
	name = "CatalogSortData_PreviewColumnsByScreenSizeEntry",
	fullName = "roblox.apppageplatform.shared.v1beta1.PreviewColumnsByScreenSizeEntry"
}
Data.CatalogSortData_PreviewColumnsByScreenSizeEntry = Module4
TypeRegistryModule.default:register(Data.CatalogSortData_PreviewColumnsByScreenSizeEntry)

return {
	CatalogSortContentData = Data.CatalogSortContentData,
	CatalogSortCardItemFooter = Data.CatalogSortCardItemFooter,
	CatalogSortCardStyle = Data.CatalogSortCardStyle,
	CatalogSortData = Data.CatalogSortData
}