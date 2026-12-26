-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Unknowns = {}
local Family = Font.fromEnum(Enum.Font.Cartoon).Family
local ComicNeueFontFamily = require(script.Parent.Parent.Parent.App.Style.Constants).ComicNeueFontFamily

local function getFaceKey(Unknown): string --[[ Line: 8 | Recovered 2 calls inlined by the compiler ]]
	return `{Unknown.Family}|{Unknown.Weight.Value}|{Unknown.Style.Value}`
end

for _, EnumItem in Enum.Font:GetEnumItems() do
	if EnumItem ~= Enum.Font.Unknown then
		local Success, Result = pcall(Font.fromEnum, EnumItem)
		
		if Success then
			Unknowns[getFaceKey(Result)] = EnumItem
		end
	end
end
local function getBuilderSansFallback(Weight)
	return if Enum.FontWeight.ExtraBold.Value <= Weight.Value then Enum.Font.BuilderSansExtraBold elseif Enum.FontWeight.SemiBold.Value <= Weight.Value then Enum.Font.BuilderSansBold elseif Enum.FontWeight.Medium.Value <= Weight.Value then Enum.Font.BuilderSansMedium else Enum.Font.BuilderSans
end

local function getComicNeueFallback(Unknown) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ComicNeueFontFamily (copy), Family (copy)
	return if Unknown.Family == ComicNeueFontFamily or Unknown.Family == Family then Enum.Font.Cartoon else nil
end

return function(Unknown)
	-- upvalues: Unknowns (copy), ComicNeueFontFamily (copy), Family (copy), getBuilderSansFallback (copy), getFaceKey (copy), getComicNeueFallback (copy)
	if typeof(Unknown) ~= "EnumItem" then
		local Unknown1 = Unknowns[getFaceKey(Unknown)]
		
		if Unknown1 then
			return Unknown1, false
		end
		local ComicNeueFallback = getComicNeueFallback(Unknown)
		
		if ComicNeueFallback then
			return ComicNeueFallback, true
		else
			return getBuilderSansFallback(Unknown.Weight), true
		end
	elseif Unknown == Enum.Font.Unknown then
		return nil, false
	else
		return Unknown, false
	end
end