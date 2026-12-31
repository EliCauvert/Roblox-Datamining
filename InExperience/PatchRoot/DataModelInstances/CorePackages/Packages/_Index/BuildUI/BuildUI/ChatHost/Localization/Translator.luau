local LocalizationService = game:GetService("LocalizationService")
local GeneratedTranslationsModule = require(script.Parent.Parent.Generated.Translations.GeneratedTranslations)
local t = {}

for _, value in GeneratedTranslationsModule do
	t[value.Key] = true
end
local function _()
	-- upvalues: GeneratedTranslationsModule (copy)
	local BuildUILocalization = Instance.new("LocalizationTable")
	BuildUILocalization.Name = "BuildUILocalization"
	BuildUILocalization.Archivable = false
	BuildUILocalization.SourceLocaleId = "en-us"
	BuildUILocalization:SetEntries(GeneratedTranslationsModule)
	
	return BuildUILocalization
end

local BuildUILocalization = Instance.new("LocalizationTable")
BuildUILocalization.Name = "BuildUILocalization"
BuildUILocalization.Archivable = false
BuildUILocalization.SourceLocaleId = "en-us"
BuildUILocalization:SetEntries(GeneratedTranslationsModule)
local t1 = {}

local function getTranslatorForLocale(EnUs)
	-- upvalues: t1 (copy), BuildUILocalization (copy)
	local EnUs1 = if EnUs == "" then "en-us" else EnUs
	local Entry = t1[EnUs1]
	
	if Entry ~= nil then
		return Entry
	end
	local Success, Result = pcall(function()
		-- upvalues: BuildUILocalization (upval), EnUs1 (copy)
		return (BuildUILocalization:GetTranslator(EnUs1))
	end)
	
	if Success and Result ~= nil then
		t1[EnUs1] = Result
		
		return Result
	end
	local EnUs2 = t1["en-us"]
	
	if EnUs2 == nil then
		EnUs2 = BuildUILocalization:GetTranslator("en-us")
		t1["en-us"] = EnUs2
	end
	return EnUs2
end

local _ = function()
	-- upvalues: LocalizationService (copy)
	local Success, Result = pcall(function()
		-- upvalues: LocalizationService (upval)
		return LocalizationService.RobloxLocaleId
	end)
	
	return if Success and typeof(Result) == "string" and Result ~= "" then Result else "en-us"
end

local function formatByKeyWithFallback(Key, p1, Translator)
	-- upvalues: t (copy), t1 (copy), BuildUILocalization (copy)
	if not t[Key] then
		return Key
	end
	local Success, Result = pcall(function()
		-- upvalues: Translator (copy), Key (copy), p1 (copy)
		return Translator:FormatByKey(Key, p1)
	end)
	
	if Success and typeof(Result) == "string" then
		return Result
	elseif Translator.LocaleId == "zh-cjv" then
		return ""
	else
		local Success1, Result1 = pcall(function()
			-- upvalues: t1 (upval), BuildUILocalization (upval), Key (copy), p1 (copy)
			local EnUs = t1["en-us"]
			local EnUs1 = nil
			
			if EnUs == nil then
				local LocaleId = "en-us"
				local Success, Result = pcall(function()
					-- upvalues: BuildUILocalization (upval), LocaleId (copy)
					return (BuildUILocalization:GetTranslator(LocaleId))
				end)
				
				if Success and Result ~= nil then
					t1["en-us"] = Result
					EnUs1 = Result
				else
					local EnUs2 = t1["en-us"]
					
					if EnUs2 == nil then
						EnUs2 = BuildUILocalization:GetTranslator("en-us")
						t1["en-us"] = EnUs2
					end
					EnUs1 = EnUs2
				end
			else
				EnUs1 = EnUs
			end
			return EnUs1:FormatByKey(Key, p1)
		end)
		
		return if Success1 and typeof(Result1) == "string" then Result1 else Key
	end
end

return {
	HasKey = function(_, p1): boolean
		-- upvalues: t (copy)
		return t[p1] == true
	end,
	FormatByKey = function(_, Key, p1)
		-- upvalues: formatByKeyWithFallback (copy), getTranslatorForLocale (copy), LocalizationService (copy)
		local Success, Result = pcall(function()
			-- upvalues: LocalizationService (upval)
			return LocalizationService.RobloxLocaleId
		end)
		
		return (formatByKeyWithFallback(Key, p1, (getTranslatorForLocale(if Success and typeof(Result) == "string" and Result ~= "" then Result else "en-us"))))
	end,
	FormatByKeyForLocale = function(_, p1, p2, p3)
		-- upvalues: formatByKeyWithFallback (copy), getTranslatorForLocale (copy)
		return (formatByKeyWithFallback(p1, p3, (getTranslatorForLocale(p2))))
	end
}