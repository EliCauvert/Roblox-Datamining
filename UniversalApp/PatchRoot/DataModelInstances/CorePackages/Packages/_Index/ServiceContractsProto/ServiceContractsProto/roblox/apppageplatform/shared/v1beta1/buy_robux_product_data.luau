-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 35.0ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		product_id = if p1 == nil or p1.product_id == nil then "" else p1.product_id,
		provider_product_id = if p1 == nil or p1.provider_product_id == nil then "" else p1.provider_product_id,
		robux_amount = if p1 == nil or p1.robux_amount == nil then 0 else p1.robux_amount,
		non_promotional_platform_robux_amount = if p1 == nil or p1.non_promotional_platform_robux_amount == nil then nil else p1.non_promotional_platform_robux_amount,
		display_price = if p1 == nil or p1.display_price == nil then "" else p1.display_price,
		display_name = if p1 == nil or p1.display_name == nil then "" else p1.display_name,
		inline_badge = if p1 == nil or p1.inline_badge == nil then nil else p1.inline_badge,
		is_call_to_action = p1 ~= nil and p1.is_call_to_action ~= nil and p1.is_call_to_action,
		bonus_robux = if p1 == nil or p1.bonus_robux == nil then nil else p1.bonus_robux
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.product_id ~= nil and self.product_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.product_id)
	end
	if self.provider_product_id ~= nil and self.provider_product_id ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.provider_product_id)
	end
	if self.robux_amount ~= nil and self.robux_amount ~= 0 then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult3, WriteTagResult2_2, self.robux_amount)
	end
	if self.non_promotional_platform_robux_amount ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, self.non_promotional_platform_robux_amount)
	end
	if self.display_price ~= nil and self.display_price ~= "" then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.display_price)
	end
	if self.display_name ~= nil and self.display_name ~= "" then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult6, WriteTagResult2_5, self.display_name)
	end
	if self.inline_badge ~= nil then
		local EncodeResult = self.inline_badge:encode()
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult7, WriteTagResult2_6, EncodeResult, buffer.len(EncodeResult))
	end
	if self.is_call_to_action then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult8, WriteTagResult2_7, if self.is_call_to_action then 1 else 0)
	end
	if self.bonus_robux ~= nil then
		local EncodeResult = self.bonus_robux:encode()
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult9, WriteTagResult2_8, EncodeResult, buffer.len(EncodeResult))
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
			if Tag == 3 then
				NewModule.robux_amount, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 4 then
				NewModule.non_promotional_platform_robux_amount, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 8 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_call_to_action = VarInt ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.product_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.provider_product_id = buffer.tostring(Buffer2)
			elseif Tag == 5 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.display_price = buffer.tostring(Buffer3)
			elseif Tag == 6 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.display_name = buffer.tostring(Buffer4)
			elseif Tag == 7 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.inline_badge = T.BuyRobuxInlineBadgeData.decode(Buffer5)
			elseif Tag == 9 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.bonus_robux = T.BuyRobuxBonusRobuxData.decode(Buffer6)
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
	
	if self.product_id ~= nil and self.product_id ~= "" then
		T.productId = self.product_id
	end
	if self.provider_product_id ~= nil and self.provider_product_id ~= "" then
		T.providerProductId = self.provider_product_id
	end
	if self.robux_amount ~= nil and self.robux_amount ~= 0 then
		T.robuxAmount = self.robux_amount
	end
	if self.non_promotional_platform_robux_amount ~= nil then
		T.nonPromotionalPlatformRobuxAmount = self.non_promotional_platform_robux_amount
	end
	if self.display_price ~= nil and self.display_price ~= "" then
		T.displayPrice = self.display_price
	end
	if self.display_name ~= nil and self.display_name ~= "" then
		T.displayName = self.display_name
	end
	if self.inline_badge ~= nil then
		T.inlineBadge = self.inline_badge:jsonEncode()
	end
	if self.is_call_to_action then
		T.isCallToAction = self.is_call_to_action
	end
	if self.bonus_robux ~= nil then
		T.bonusRobux = self.bonus_robux:jsonEncode()
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), T (copy)
	local NewModule = Module.new()
	
	if self.product_id ~= nil then
		NewModule.product_id = self.product_id
	end
	if self.productId ~= nil then
		NewModule.product_id = self.productId
	end
	if self.provider_product_id ~= nil then
		NewModule.provider_product_id = self.provider_product_id
	end
	if self.providerProductId ~= nil then
		NewModule.provider_product_id = self.providerProductId
	end
	if self.robux_amount ~= nil then
		NewModule.robux_amount = self.robux_amount
	end
	if self.robuxAmount ~= nil then
		NewModule.robux_amount = self.robuxAmount
	end
	if self.non_promotional_platform_robux_amount ~= nil then
		NewModule.non_promotional_platform_robux_amount = self.non_promotional_platform_robux_amount
	end
	if self.nonPromotionalPlatformRobuxAmount ~= nil then
		NewModule.non_promotional_platform_robux_amount = self.nonPromotionalPlatformRobuxAmount
	end
	if self.display_price ~= nil then
		NewModule.display_price = self.display_price
	end
	if self.displayPrice ~= nil then
		NewModule.display_price = self.displayPrice
	end
	if self.display_name ~= nil then
		NewModule.display_name = self.display_name
	end
	if self.displayName ~= nil then
		NewModule.display_name = self.displayName
	end
	if self.inline_badge ~= nil then
		NewModule.inline_badge = T.BuyRobuxInlineBadgeData.jsonDecode(self.inline_badge)
	end
	if self.inlineBadge ~= nil then
		NewModule.inline_badge = T.BuyRobuxInlineBadgeData.jsonDecode(self.inlineBadge)
	end
	if self.is_call_to_action ~= nil then
		NewModule.is_call_to_action = self.is_call_to_action
	end
	if self.isCallToAction ~= nil then
		NewModule.is_call_to_action = self.isCallToAction
	end
	if self.bonus_robux ~= nil then
		NewModule.bonus_robux = T.BuyRobuxBonusRobuxData.jsonDecode(self.bonus_robux)
	end
	if self.bonusRobux ~= nil then
		NewModule.bonus_robux = T.BuyRobuxBonusRobuxData.jsonDecode(self.bonusRobux)
	end
	return NewModule
end

Module.descriptor = {
	name = "BuyRobuxOneTimeProductData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxOneTimeProductData"
}
T.BuyRobuxOneTimeProductData = Module
TypeRegistryModule.default:register(T.BuyRobuxOneTimeProductData)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		name = if p1 == nil or p1.name == nil then "" else p1.name,
		variant = if p1 == nil or p1.variant == nil then "" else p1.variant
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.name ~= nil and self.name ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.name)
	end
	if self.variant ~= nil and self.variant ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.variant)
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
				NewModule.name = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.variant = buffer.tostring(Buffer2)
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
	
	if self.name ~= nil and self.name ~= "" then
		T.name = self.name
	end
	if self.variant ~= nil and self.variant ~= "" then
		T.variant = self.variant
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new()
	
	if self.name ~= nil then
		NewModule.name = self.name
	end
	if self.variant ~= nil then
		NewModule.variant = self.variant
	end
	return NewModule
end

Module1.descriptor = {
	name = "BuyRobuxIconData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxIconData"
}
T.BuyRobuxIconData = Module1
TypeRegistryModule.default:register(T.BuyRobuxIconData)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		icon = if p1 == nil or p1.icon == nil then nil else p1.icon,
		text = if p1 == nil or p1.text == nil then "" else p1.text
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.icon ~= nil then
		local EncodeResult = self.icon:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.text ~= nil and self.text ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.text)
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
				NewModule.icon = T.BuyRobuxIconData.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.text = buffer.tostring(Buffer2)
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
	
	if self.icon ~= nil then
		T.icon = self.icon:jsonEncode()
	end
	if self.text ~= nil and self.text ~= "" then
		T.text = self.text
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy), T (copy)
	local NewModule = Module2.new()
	
	if self.icon ~= nil then
		NewModule.icon = T.BuyRobuxIconData.jsonDecode(self.icon)
	end
	if self.text ~= nil then
		NewModule.text = self.text
	end
	return NewModule
end

Module2.descriptor = {
	name = "BuyRobuxInlineBadgeData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxInlineBadgeData"
}
T.BuyRobuxInlineBadgeData = Module2
TypeRegistryModule.default:register(T.BuyRobuxInlineBadgeData)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		amount = if p1 == nil or p1.amount == nil then 0 else p1.amount,
		icon = if p1 == nil or p1.icon == nil then nil else p1.icon,
		text = if p1 == nil or p1.text == nil then "" else p1.text
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.amount ~= nil and self.amount ~= 0 then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, self.amount)
	end
	if self.icon ~= nil then
		local EncodeResult = self.icon:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	if self.text ~= nil and self.text ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.text)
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
			if Tag == 1 then
				NewModule.amount, A = ProtoModule.readVarIntI64(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.icon = T.BuyRobuxIconData.decode(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.text = buffer.tostring(Buffer2)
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
	
	if self.amount ~= nil and self.amount ~= 0 then
		T.amount = self.amount
	end
	if self.icon ~= nil then
		T.icon = self.icon:jsonEncode()
	end
	if self.text ~= nil and self.text ~= "" then
		T.text = self.text
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy), T (copy)
	local NewModule = Module3.new()
	
	if self.amount ~= nil then
		NewModule.amount = self.amount
	end
	if self.icon ~= nil then
		NewModule.icon = T.BuyRobuxIconData.jsonDecode(self.icon)
	end
	if self.text ~= nil then
		NewModule.text = self.text
	end
	return NewModule
end

Module3.descriptor = {
	name = "BuyRobuxBonusRobuxData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxBonusRobuxData"
}
T.BuyRobuxBonusRobuxData = Module3
TypeRegistryModule.default:register(T.BuyRobuxBonusRobuxData)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		product_id = if p1 == nil or p1.product_id == nil then "" else p1.product_id,
		is_free_trial = p1 ~= nil and p1.is_free_trial ~= nil and p1.is_free_trial,
		display_price = if p1 == nil or p1.display_price == nil then "" else p1.display_price,
		benefits = if p1 == nil or p1.benefits == nil then {} else p1.benefits,
		robux_amount = if p1 == nil or p1.robux_amount == nil then 0 else p1.robux_amount,
		strikethrough_display_price = if p1 == nil or p1.strikethrough_display_price == nil then nil else p1.strikethrough_display_price,
		is_redirect = p1 ~= nil and p1.is_redirect ~= nil and p1.is_redirect,
		button_text = if p1 == nil or p1.button_text == nil then "" else p1.button_text,
		title = if p1 == nil or p1.title == nil then "" else p1.title,
		billing_period_selection = if p1 == nil or p1.billing_period_selection == nil then nil else p1.billing_period_selection
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.product_id ~= nil and self.product_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.product_id)
	end
	if self.is_free_trial then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, if self.is_free_trial then 1 else 0)
	end
	if self.display_price ~= nil and self.display_price ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.display_price)
	end
	if self.benefits ~= nil and #self.benefits > 0 then
		for _, Benefit in self.benefits do
			local EncodeResult = Benefit:encode()
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.robux_amount ~= nil and self.robux_amount ~= 0 then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult5, WriteTagResult2_4, self.robux_amount)
	end
	if self.strikethrough_display_price ~= nil then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult6, WriteTagResult2_5, self.strikethrough_display_price)
	end
	if self.is_redirect then
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult7, WriteTagResult2_6, if self.is_redirect then 1 else 0)
	end
	if self.button_text ~= nil and self.button_text ~= "" then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 11, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult8, WriteTagResult2_7, self.button_text)
	end
	if self.title ~= nil and self.title ~= "" then
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 12, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult9, WriteTagResult2_8, self.title)
	end
	if self.billing_period_selection ~= nil then
		local EncodeResult = self.billing_period_selection:encode()
		local WriteTagResult10, WriteTagResult2_9 = ProtoModule.writeTag(Buf, Count, 13, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult10, WriteTagResult2_9, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module4.decode(Buf)
	-- upvalues: Module4 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module4.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 4 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_free_trial = VarInt ~= 0
			elseif Tag == 7 then
				NewModule.robux_amount, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 9 then
				local VarInt1
				VarInt1, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_redirect = VarInt1 ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.product_id = buffer.tostring(Buffer1)
			elseif Tag == 5 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.display_price = buffer.tostring(Buffer2)
			elseif Tag == 6 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.benefits, T.BuyRobuxSubscriptionBenefitData.decode(Buffer3))
			elseif Tag == 8 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.strikethrough_display_price = buffer.tostring(Buffer4)
			elseif Tag == 11 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.button_text = buffer.tostring(Buffer5)
			elseif Tag == 12 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.title = buffer.tostring(Buffer6)
			elseif Tag == 13 then
				local Buffer7
				Buffer7, A = ProtoModule.readBuffer(Buf, A)
				NewModule.billing_period_selection = T.BuyRobuxSubscriptionBillingPeriodSelectionData.decode(Buffer7)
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

function Module4:jsonEncode()
	local T = {}
	
	if self.product_id ~= nil and self.product_id ~= "" then
		T.productId = self.product_id
	end
	if self.is_free_trial then
		T.isFreeTrial = self.is_free_trial
	end
	if self.display_price ~= nil and self.display_price ~= "" then
		T.displayPrice = self.display_price
	end
	if self.benefits ~= nil and #self.benefits > 0 then
		local Benefits = {}
		
		for _, Benefit in self.benefits do
			table.insert(Benefits, Benefit:jsonEncode())
		end
		T.benefits = Benefits
	end
	if self.robux_amount ~= nil and self.robux_amount ~= 0 then
		T.robuxAmount = self.robux_amount
	end
	if self.strikethrough_display_price ~= nil then
		T.strikethroughDisplayPrice = self.strikethrough_display_price
	end
	if self.is_redirect then
		T.isRedirect = self.is_redirect
	end
	if self.button_text ~= nil and self.button_text ~= "" then
		T.buttonText = self.button_text
	end
	if self.title ~= nil and self.title ~= "" then
		T.title = self.title
	end
	if self.billing_period_selection ~= nil then
		T.billingPeriodSelection = self.billing_period_selection:jsonEncode()
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy), T (copy)
	local NewModule = Module4.new()
	
	if self.product_id ~= nil then
		NewModule.product_id = self.product_id
	end
	if self.productId ~= nil then
		NewModule.product_id = self.productId
	end
	if self.is_free_trial ~= nil then
		NewModule.is_free_trial = self.is_free_trial
	end
	if self.isFreeTrial ~= nil then
		NewModule.is_free_trial = self.isFreeTrial
	end
	if self.display_price ~= nil then
		NewModule.display_price = self.display_price
	end
	if self.displayPrice ~= nil then
		NewModule.display_price = self.displayPrice
	end
	if self.benefits ~= nil then
		local Benefits = {}
		
		for _, Benefit in self.benefits do
			table.insert(Benefits, T.BuyRobuxSubscriptionBenefitData.jsonDecode(Benefit))
		end
		NewModule.benefits = Benefits
	end
	if self.robux_amount ~= nil then
		NewModule.robux_amount = self.robux_amount
	end
	if self.robuxAmount ~= nil then
		NewModule.robux_amount = self.robuxAmount
	end
	if self.strikethrough_display_price ~= nil then
		NewModule.strikethrough_display_price = self.strikethrough_display_price
	end
	if self.strikethroughDisplayPrice ~= nil then
		NewModule.strikethrough_display_price = self.strikethroughDisplayPrice
	end
	if self.is_redirect ~= nil then
		NewModule.is_redirect = self.is_redirect
	end
	if self.isRedirect ~= nil then
		NewModule.is_redirect = self.isRedirect
	end
	if self.button_text ~= nil then
		NewModule.button_text = self.button_text
	end
	if self.buttonText ~= nil then
		NewModule.button_text = self.buttonText
	end
	if self.title ~= nil then
		NewModule.title = self.title
	end
	if self.billing_period_selection ~= nil then
		NewModule.billing_period_selection = T.BuyRobuxSubscriptionBillingPeriodSelectionData.jsonDecode(self.billing_period_selection)
	end
	if self.billingPeriodSelection ~= nil then
		NewModule.billing_period_selection = T.BuyRobuxSubscriptionBillingPeriodSelectionData.jsonDecode(self.billingPeriodSelection)
	end
	return NewModule
end

Module4.descriptor = {
	name = "BuyRobuxSubscriptionProductData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionProductData"
}
T.BuyRobuxSubscriptionProductData = Module4
TypeRegistryModule.default:register(T.BuyRobuxSubscriptionProductData)
local Module5 = {}
Module5.__index = Module5

function Module5.new(p1)
	-- upvalues: Module5 (copy)
	return (setmetatable({
		title = if p1 == nil or p1.title == nil then "" else p1.title,
		description = if p1 == nil or p1.description == nil then "" else p1.description,
		best_value_text = if p1 == nil or p1.best_value_text == nil then "" else p1.best_value_text,
		options = if p1 == nil or p1.options == nil then {} else p1.options,
		terms_url_path = if p1 == nil or p1.terms_url_path == nil then "" else p1.terms_url_path
	}, Module5))
end

function Module5:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.title ~= nil and self.title ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.title)
	end
	if self.description ~= nil and self.description ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.description)
	end
	if self.best_value_text ~= nil and self.best_value_text ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.best_value_text)
	end
	if self.options ~= nil and #self.options > 0 then
		for _, Option in self.options do
			local EncodeResult = Option:encode()
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.terms_url_path ~= nil and self.terms_url_path ~= "" then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.terms_url_path)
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
				NewModule.title = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.best_value_text = buffer.tostring(Buffer3)
			elseif Tag == 4 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.options, T.BuyRobuxSubscriptionBillingPeriodOptionData.decode(Buffer4))
			elseif Tag == 5 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.terms_url_path = buffer.tostring(Buffer5)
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
	
	if self.title ~= nil and self.title ~= "" then
		T.title = self.title
	end
	if self.description ~= nil and self.description ~= "" then
		T.description = self.description
	end
	if self.best_value_text ~= nil and self.best_value_text ~= "" then
		T.bestValueText = self.best_value_text
	end
	if self.options ~= nil and #self.options > 0 then
		local Options = {}
		
		for _, Option in self.options do
			table.insert(Options, Option:jsonEncode())
		end
		T.options = Options
	end
	if self.terms_url_path ~= nil and self.terms_url_path ~= "" then
		T.termsUrlPath = self.terms_url_path
	end
	return T
end

function Module5:jsonDecode()
	-- upvalues: Module5 (copy), T (copy)
	local NewModule = Module5.new()
	
	if self.title ~= nil then
		NewModule.title = self.title
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.best_value_text ~= nil then
		NewModule.best_value_text = self.best_value_text
	end
	if self.bestValueText ~= nil then
		NewModule.best_value_text = self.bestValueText
	end
	if self.options ~= nil then
		local Options = {}
		
		for _, Option in self.options do
			table.insert(Options, T.BuyRobuxSubscriptionBillingPeriodOptionData.jsonDecode(Option))
		end
		NewModule.options = Options
	end
	if self.terms_url_path ~= nil then
		NewModule.terms_url_path = self.terms_url_path
	end
	if self.termsUrlPath ~= nil then
		NewModule.terms_url_path = self.termsUrlPath
	end
	return NewModule
end

Module5.descriptor = {
	name = "BuyRobuxSubscriptionBillingPeriodSelectionData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionBillingPeriodSelectionData"
}
T.BuyRobuxSubscriptionBillingPeriodSelectionData = Module5
TypeRegistryModule.default:register(T.BuyRobuxSubscriptionBillingPeriodSelectionData)
local Module6 = {}
Module6.__index = Module6

function Module6.new(p1)
	-- upvalues: Module6 (copy)
	return (setmetatable({
		product_id = if p1 == nil or p1.product_id == nil then "" else p1.product_id,
		months = if p1 == nil or p1.months == nil then 0 else p1.months,
		title = if p1 == nil or p1.title == nil then "" else p1.title,
		description = if p1 == nil or p1.description == nil then nil else p1.description,
		display_price = if p1 == nil or p1.display_price == nil then "" else p1.display_price,
		strikethrough_display_price = if p1 == nil or p1.strikethrough_display_price == nil then nil else p1.strikethrough_display_price,
		is_best_value = p1 ~= nil and p1.is_best_value ~= nil and p1.is_best_value,
		is_free_trial = p1 ~= nil and p1.is_free_trial ~= nil and p1.is_free_trial,
		button_text = if p1 == nil or p1.button_text == nil then "" else p1.button_text,
		legal_text = if p1 == nil or p1.legal_text == nil then "" else p1.legal_text
	}, Module6))
end

function Module6:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.product_id ~= nil and self.product_id ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.product_id)
	end
	if self.months ~= nil and self.months ~= 0 then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, self.months)
	end
	if self.title ~= nil and self.title ~= "" then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.title)
	end
	if self.description ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.description)
	end
	if self.display_price ~= nil and self.display_price ~= "" then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.display_price)
	end
	if self.strikethrough_display_price ~= nil then
		local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult7, WriteTagResult2_6, self.strikethrough_display_price)
	end
	if self.is_best_value then
		local WriteTagResult9, WriteTagResult2_8 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult9, WriteTagResult2_8, if self.is_best_value then 1 else 0)
	end
	if self.is_free_trial then
		local WriteTagResult10, WriteTagResult2_9 = ProtoModule.writeTag(Buf, Count, 8, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult10, WriteTagResult2_9, if self.is_free_trial then 1 else 0)
	end
	if self.button_text ~= nil and self.button_text ~= "" then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 9, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult6, WriteTagResult2_5, self.button_text)
	end
	if self.legal_text ~= nil and self.legal_text ~= "" then
		local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 10, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult8, WriteTagResult2_7, self.legal_text)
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
			if Tag == 2 then
				NewModule.months, A = ProtoModule.readVarIntI32(Buf, A)
			elseif Tag == 7 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_best_value = VarInt ~= 0
			elseif Tag == 8 then
				local VarInt1
				VarInt1, A = ProtoModule.readVarInt(Buf, A)
				NewModule.is_free_trial = VarInt1 ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.product_id = buffer.tostring(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.title = buffer.tostring(Buffer2)
			elseif Tag == 4 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer3)
			elseif Tag == 5 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.display_price = buffer.tostring(Buffer4)
			elseif Tag == 6 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.strikethrough_display_price = buffer.tostring(Buffer5)
			elseif Tag == 9 then
				local Buffer6
				Buffer6, A = ProtoModule.readBuffer(Buf, A)
				NewModule.button_text = buffer.tostring(Buffer6)
			elseif Tag == 10 then
				local Buffer7
				Buffer7, A = ProtoModule.readBuffer(Buf, A)
				NewModule.legal_text = buffer.tostring(Buffer7)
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

function Module6:jsonEncode()
	local T = {}
	
	if self.product_id ~= nil and self.product_id ~= "" then
		T.productId = self.product_id
	end
	if self.months ~= nil and self.months ~= 0 then
		T.months = self.months
	end
	if self.title ~= nil and self.title ~= "" then
		T.title = self.title
	end
	if self.description ~= nil then
		T.description = self.description
	end
	if self.display_price ~= nil and self.display_price ~= "" then
		T.displayPrice = self.display_price
	end
	if self.strikethrough_display_price ~= nil then
		T.strikethroughDisplayPrice = self.strikethrough_display_price
	end
	if self.is_best_value then
		T.isBestValue = self.is_best_value
	end
	if self.is_free_trial then
		T.isFreeTrial = self.is_free_trial
	end
	if self.button_text ~= nil and self.button_text ~= "" then
		T.buttonText = self.button_text
	end
	if self.legal_text ~= nil and self.legal_text ~= "" then
		T.legalText = self.legal_text
	end
	return T
end

function Module6:jsonDecode()
	-- upvalues: Module6 (copy)
	local NewModule = Module6.new()
	
	if self.product_id ~= nil then
		NewModule.product_id = self.product_id
	end
	if self.productId ~= nil then
		NewModule.product_id = self.productId
	end
	if self.months ~= nil then
		NewModule.months = self.months
	end
	if self.title ~= nil then
		NewModule.title = self.title
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.display_price ~= nil then
		NewModule.display_price = self.display_price
	end
	if self.displayPrice ~= nil then
		NewModule.display_price = self.displayPrice
	end
	if self.strikethrough_display_price ~= nil then
		NewModule.strikethrough_display_price = self.strikethrough_display_price
	end
	if self.strikethroughDisplayPrice ~= nil then
		NewModule.strikethrough_display_price = self.strikethroughDisplayPrice
	end
	if self.is_best_value ~= nil then
		NewModule.is_best_value = self.is_best_value
	end
	if self.isBestValue ~= nil then
		NewModule.is_best_value = self.isBestValue
	end
	if self.is_free_trial ~= nil then
		NewModule.is_free_trial = self.is_free_trial
	end
	if self.isFreeTrial ~= nil then
		NewModule.is_free_trial = self.isFreeTrial
	end
	if self.button_text ~= nil then
		NewModule.button_text = self.button_text
	end
	if self.buttonText ~= nil then
		NewModule.button_text = self.buttonText
	end
	if self.legal_text ~= nil then
		NewModule.legal_text = self.legal_text
	end
	if self.legalText ~= nil then
		NewModule.legal_text = self.legalText
	end
	return NewModule
end

Module6.descriptor = {
	name = "BuyRobuxSubscriptionBillingPeriodOptionData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionBillingPeriodOptionData"
}
T.BuyRobuxSubscriptionBillingPeriodOptionData = Module6
TypeRegistryModule.default:register(T.BuyRobuxSubscriptionBillingPeriodOptionData)
local Module7 = {}
Module7.__index = Module7

function Module7.new(p1)
	-- upvalues: Module7 (copy)
	return (setmetatable({
		icon = if p1 == nil or p1.icon == nil then nil else p1.icon,
		text = if p1 == nil or p1.text == nil then "" else p1.text
	}, Module7))
end

function Module7:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.icon ~= nil then
		local EncodeResult = self.icon:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.text ~= nil and self.text ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.text)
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
				NewModule.icon = T.BuyRobuxIconData.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.text = buffer.tostring(Buffer2)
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
	
	if self.icon ~= nil then
		T.icon = self.icon:jsonEncode()
	end
	if self.text ~= nil and self.text ~= "" then
		T.text = self.text
	end
	return T
end

function Module7:jsonDecode()
	-- upvalues: Module7 (copy), T (copy)
	local NewModule = Module7.new()
	
	if self.icon ~= nil then
		NewModule.icon = T.BuyRobuxIconData.jsonDecode(self.icon)
	end
	if self.text ~= nil then
		NewModule.text = self.text
	end
	return NewModule
end

Module7.descriptor = {
	name = "BuyRobuxSubscriptionBenefitData",
	fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionBenefitData"
}
T.BuyRobuxSubscriptionBenefitData = Module7
TypeRegistryModule.default:register(T.BuyRobuxSubscriptionBenefitData)

return {
	BuyRobuxOneTimeProductData = T.BuyRobuxOneTimeProductData,
	BuyRobuxIconData = T.BuyRobuxIconData,
	BuyRobuxInlineBadgeData = T.BuyRobuxInlineBadgeData,
	BuyRobuxBonusRobuxData = T.BuyRobuxBonusRobuxData,
	BuyRobuxSubscriptionProductData = T.BuyRobuxSubscriptionProductData,
	BuyRobuxSubscriptionBillingPeriodSelectionData = T.BuyRobuxSubscriptionBillingPeriodSelectionData,
	BuyRobuxSubscriptionBillingPeriodOptionData = T.BuyRobuxSubscriptionBillingPeriodOptionData,
	BuyRobuxSubscriptionBenefitData = T.BuyRobuxSubscriptionBenefitData
}