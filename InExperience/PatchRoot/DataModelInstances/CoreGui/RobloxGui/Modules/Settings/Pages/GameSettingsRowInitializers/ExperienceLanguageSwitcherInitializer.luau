-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.8ms ]]

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CorePackages = game:GetService("CorePackages")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UtilityModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.Utility)
local NewResult = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local UgcLocaleFromGameJoinEnabledEngineFeature = game:GetEngineFeature("UgcLocaleFromGameJoinEnabled")
local Map = {
	sq = "sq_al",
	ar = "ar_001",
	bn = "bn_bd",
	nb = "nb_no",
	bs = "bs_ba",
	bg = "bg_bg",
	my = "my_mm",
	["zh-hans"] = "zh_cn",
	["zh-hant"] = "zh_tw",
	hr = "hr_hr",
	cs = "cs_cz",
	da = "da_dk",
	nl = "nl_nl",
	en = "en_us",
	et = "et_ee",
	fil = "fil_ph",
	fi = "fi_fi",
	fr = "fr_fr",
	ka = "ka_ge",
	de = "de_de",
	el = "el_gr",
	hi = "hi_in",
	hu = "hu_hu",
	id = "id_id",
	it = "it_it",
	ja = "ja_jp",
	kk = "kk_kz",
	km = "km_kh",
	ko = "ko_kr",
	lv = "lv_lv",
	lt = "lt_lt",
	ms = "ms_my",
	pl = "pl_pl",
	pt = "pt_br",
	ro = "ro_ro",
	ru = "ru_ru",
	sr = "sr_rs",
	si = "si_lk",
	sk = "sk_sk",
	sl = "sl_sl",
	es = "es_es",
	sv = "sv_se",
	th = "th_th",
	tr = "tr_tr",
	uk = "uk_ua",
	vi = "vi_vn"
}

return function(p1, p2, Callback)
	-- upvalues: Players (copy), Url (copy), HttpService (copy), UtilityModule (copy), RobloxTranslatorModule (copy), NewResult (copy), UgcLocaleFromGameJoinEnabledEngineFeature (copy), LocalPlayer (copy), RunService (copy), Map (copy)
	local v1 = 1
	local v2 = 1
	local Flag = false
	local Locale = nil
	local v3 = Players.LocalPlayer.LocaleId:gsub("-", "_")
	local v4 = nil
	local Locales = {}
	local List = {}
	local LanguageInfos = {}
	local Locales1 = {}
	local Ids = {}
	local List1 = {}
	local Text = Url.LOCALE_URL .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
	local RequestInternalResult = HttpService:RequestInternal({ Method = "GET", Url = Text })
	local Text1 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/source-language/games/%d", game.GameId)
	local RequestInternalResult1 = HttpService:RequestInternal({ Method = "GET", Url = Text1 })
	local Text2 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/supported-languages/games/%d/in-experience-language-selection", game.GameId)
	local RequestInternalResult2 = HttpService:RequestInternal({ Method = "GET", Url = Text2 })
	local Text3 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
	local RequestInternalResult3 = HttpService:RequestInternal({ Method = "GET", Url = Text3 })
	
	local function tryGetErrorMessage(p3, p4)
		local StatusCode = nil
		
		if not p3 or not p4 or not p4.StatusCode then
			StatusCode = "Connection error"
			
			return StatusCode
		end
		if p4.StatusCode == 401 then
			StatusCode = "Unauthorized"
			
			return StatusCode
		end
		if p4.StatusCode < 200 or p4.StatusCode >= 400 then
			StatusCode = p4.StatusCode
		end
		return StatusCode
	end
	
	local function createSessionDormantLanguageSwitcherRow()
		-- upvalues: p1 (copy), UtilityModule (upval), RobloxTranslatorModule (upval), p2 (copy)
		p1.LanguageSelectorFrame, p1.LanguageSelectorLabel, p1.LanguageSelectorMode = UtilityModule:AddNewRow(p1, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", {
			RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")
		}, 1)
		p1.LanguageSelectorMode:SetInteractable(false)
		p1.LanguageSelectorFrame.LayoutOrder = p2.LanguageSelectorFrame
	end
	
	local function userExperienceLanguageSettingsCallback(Enabled1, Text: string)
		-- upvalues: NewResult (upval), createSessionDormantLanguageSwitcherRow (copy), List (copy), v4 (ref), Locale (ref), List1 (copy), LanguageInfos (copy), Locales (copy), v1 (ref), v2 (ref), p1 (copy), UtilityModule (upval), RobloxTranslatorModule (upval), p2 (copy), UgcLocaleFromGameJoinEnabledEngineFeature (upval), LocalPlayer (upval), Callback (copy), Url (upval), HttpService (upval), Flag (ref), RunService (upval)
		if Enabled1 then
			local Enabled = false
			
			for _, Value in List do
				if Value == v4 then
					Enabled = true
				end
				if Value ~= Locale then
					table.insert(List1, LanguageInfos[Value].localeName)
				end
			end
			table.sort(List1)
			
			if Locale == nil or LanguageInfos[Locale].localeName == nil then
				createSessionDormantLanguageSwitcherRow()
				
				return
			end
			table.insert(List1, 1, LanguageInfos[Locale].localeName .. " (Original)")
			
			if Enabled == true then
				for i, Value in List1 do
					if i ~= 1 and Locales[Value] == v4 then
						v1 = i
						v2 = i
					end
				end
			end
			p1.LanguageSelectorFrame, p1.LanguageSelectorLabel, p1.LanguageSelectorMode = UtilityModule:AddNewRow(p1, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", List1, v1)
			p1.LanguageSelectorFrame.LayoutOrder = p2.LanguageSelectorFrame
			
			if not UgcLocaleFromGameJoinEnabledEngineFeature then
				if v1 == 1 then
					LocalPlayer:SetExperienceSettingsLocaleId(Locale)
				else
					LocalPlayer:SetExperienceSettingsLocaleId(Locales[List1[v1]])
				end
			end
			p1.LanguageSelectorMode.CurrentLocale = p1.LanguageSelectorMode.DropDownFrame.DropDownFrameTextLabel.Text
			p1.LanguageSelectorMode.IndexChanged:connect(function(p3)
				-- upvalues: p1 (upval), LanguageInfos (upval), Locale (upval), Locales (upval), List1 (upval), Callback (upval), Url (upval), HttpService (upval), v2 (upval), LocalPlayer (upval), NewResult (upval), Flag (upval), RunService (upval)
				p1.LanguageSelectorMode:SetInteractable(false)
				local LocaleId = if p3 == 1 and LanguageInfos[Locale] ~= nil then LanguageInfos[Locale].localeId else LanguageInfos[Locales[List1[p3]]].localeId
				local CurrentLocale = p1.LanguageSelectorMode.CurrentLocale
				local Item = List1[p3]
				
				if CurrentLocale ~= Item then
					p1.LanguageSelectorMode.CurrentLocale = Item
					Callback("experience_locale", CurrentLocale, Item)
				end
				local Text = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
				local RequestInternalResult = HttpService:RequestInternal({
					Method = "POST",
					Url = Text,
					Headers = { ["Content-Type"] = "application/json" },
					Body = HttpService:JSONEncode({
						settingValue = {
							settingType = "SupportedLocale",
							settingTargetId = LocaleId
						}
					})
				})
				
				local function userExperienceLanguageSettingsUpdateCallback(Enabled, StatusCode)
					-- upvalues: v2 (upval), p3 (copy), LocalPlayer (upval), Locale (upval), Locales (upval), List1 (upval), NewResult (upval), Flag (upval), p1 (upval)
					if Enabled then
						v2 = p3
						
						if p3 == 1 then
							LocalPlayer:SetExperienceSettingsLocaleId(Locale)
						else
							LocalPlayer:SetExperienceSettingsLocaleId(Locales[List1[p3]])
						end
					else
						NewResult:warning("Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. StatusCode)
						Flag = true
						p1.LanguageSelectorMode:SetSelectionIndex(v2)
					end
					p1.LanguageSelectorMode:SetInteractable(true)
				end
				
				if RunService:IsStudio() then
					v2 = p3
					
					if p3 == 1 then
						LocalPlayer:SetExperienceSettingsLocaleId(Locale)
					else
						LocalPlayer:SetExperienceSettingsLocaleId(Locales[List1[p3]])
					end
					p1.LanguageSelectorMode:SetInteractable(true)
				elseif Flag then
					Flag = false
					v2 = p3
					
					if p3 == 1 then
						LocalPlayer:SetExperienceSettingsLocaleId(Locale)
					else
						LocalPlayer:SetExperienceSettingsLocaleId(Locales[List1[p3]])
					end
					p1.LanguageSelectorMode:SetInteractable(true)
				elseif LocaleId == nil then
					NewResult:warning("Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. nil)
					Flag = true
					p1.LanguageSelectorMode:SetSelectionIndex(v2)
					p1.LanguageSelectorMode:SetInteractable(true)
				else
					RequestInternalResult:Start(function(p4, p5)
						-- upvalues: NewResult (upval), Text (copy), userExperienceLanguageSettingsUpdateCallback (copy)
						local Flag = false
						local StatusCode = nil
						
						if p4 and p5 and p5.StatusCode then
							if p5.StatusCode == 401 then
								StatusCode = "Unauthorized"
							elseif p5.StatusCode < 200 or p5.StatusCode >= 400 then
								StatusCode = p5.StatusCode
							end
						else
							StatusCode = "Connection error"
						end
						if StatusCode == nil then
							NewResult:info("User Experience Language Settings Update Request: " .. "Succeeded with code - " .. p5.StatusCode)
							Flag = true
						else
							StatusCode = "User Experience Language Settings Update Request: " .. StatusCode
							NewResult:warning("GameSettings language selector toggle: Failed to update user experience language status from GameInternationalization API for " .. Text .. " with error message: " .. StatusCode)
						end
						userExperienceLanguageSettingsUpdateCallback(Flag, StatusCode)
					end)
				end
			end)
		else
			if Text == nil then
				Text = "Execution path did not set earliest error to non-nil value."
			end
			NewResult:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Text)
			createSessionDormantLanguageSwitcherRow()
		end
	end
	
	local function experienceSourceLanguageCallback(p3, p4)
		-- upvalues: RequestInternalResult3 (copy), HttpService (upval), v4 (ref), v3 (copy), Locale (ref), Ids (copy), Locales1 (copy), NewResult (upval), Text3 (copy), userExperienceLanguageSettingsCallback (copy), createSessionDormantLanguageSwitcherRow (copy)
		if p3 then
			RequestInternalResult3:Start(function(p5, p6)
				-- upvalues: HttpService (upval), v4 (upval), v3 (upval), Locale (upval), Ids (upval), Locales1 (upval), NewResult (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval)
				local Enabled = false
				local StatusCode = nil
				
				if p5 and p6 and p6.StatusCode then
					if p6.StatusCode == 401 then
						StatusCode = "Unauthorized"
					elseif p6.StatusCode < 200 or p6.StatusCode >= 400 then
						StatusCode = p6.StatusCode
					end
				else
					StatusCode = "Connection error"
				end
				local Text = nil
				if StatusCode == nil then
					Enabled, Text = pcall(function()
						-- upvalues: HttpService (upval), p6 (copy), v4 (upval), v3 (upval), Locale (upval), Ids (upval), Locales1 (upval)
						local UserUniverseLocalizationSettingValue = HttpService:JSONDecode(p6.Body).userUniverseLocalizationSettingValue
						
						if UserUniverseLocalizationSettingValue == nil then
							v4 = v3
							
							return
						end
						local SettingTargetId = UserUniverseLocalizationSettingValue.settingTargetId
						local SettingType = UserUniverseLocalizationSettingValue.settingType
						
						if SettingTargetId == nil then
							v4 = v3
						end
						if SettingType == "SourceOrTranslation" then
							if SettingTargetId == 1 then
								v4 = Locale
							else
								v4 = v3
							end
						elseif SettingType == "LanguageFamily" then
							if Ids[SettingTargetId] == nil then
								v4 = v3
							else
								v4 = Locales1[Ids[SettingTargetId]]
							end
						elseif SettingType == "SupportedLocale" then
							if Locales1[SettingTargetId] == nil then
								v4 = v3
								
								return
							end
							v4 = Locales1[SettingTargetId]
						end
					end)
				else
					Text = "User Experience Language Setting Get Request: " .. StatusCode
				end
				if not Enabled then
					NewResult:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text3 .. " with error message: " .. Text)
				end
				userExperienceLanguageSettingsCallback(Enabled, Text)
			end)
			
			return
		end
		local Str: string = p4
		
		if Str == nil then
			Str = "Execution path did not set earliest error to non-nil value."
		end
		NewResult:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str)
		createSessionDormantLanguageSwitcherRow()
	end
	
	local function experienceSupportedLanguagesCallback(p3, p4) --[[ Line: 451 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: RequestInternalResult1 (copy), HttpService (upval), Locale (ref), Map (upval), NewResult (upval), Text1 (copy), RequestInternalResult3 (copy), v4 (ref), v3 (copy), Ids (copy), Locales1 (copy), Text3 (copy), userExperienceLanguageSettingsCallback (copy), createSessionDormantLanguageSwitcherRow (copy)
		if p3 then
			RequestInternalResult1:Start(function(p5, p6)
				-- upvalues: HttpService (upval), Locale (upval), Map (upval), NewResult (upval), Text1 (upval), p4 (ref), p3 (copy), RequestInternalResult3 (upval), v4 (upval), v3 (upval), Ids (upval), Locales1 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval), createSessionDormantLanguageSwitcherRow (upval)
				local Enabled = false
				local StatusCode = nil
				
				if p5 and p6 and p6.StatusCode then
					if p6.StatusCode == 401 then
						StatusCode = "Unauthorized"
					elseif p6.StatusCode < 200 or p6.StatusCode >= 400 then
						StatusCode = p6.StatusCode
					end
				else
					StatusCode = "Connection error"
				end
				local Text = nil
				if StatusCode == nil then
					Enabled, Text = pcall(function()
						-- upvalues: HttpService (upval), p6 (copy), Locale (upval), Map (upval)
						Locale = Map[HttpService:JSONDecode(p6.Body).languageCode]
					end)
				else
					Text = "Experience Source Language Request: " .. StatusCode
				end
				if not Enabled then
					NewResult:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text1 .. " with error message: " .. Text)
				end
				if p4 == nil then
					p4 = Text
				end
				local Str: string = p4
				
				if Enabled and p3 then
					RequestInternalResult3:Start(function(p7, p8)
						-- upvalues: HttpService (upval), v4 (upval), v3 (upval), Locale (upval), Ids (upval), Locales1 (upval), NewResult (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval)
						local Enabled = false
						local StatusCode = nil
						
						if p7 and p8 and p8.StatusCode then
							if p8.StatusCode == 401 then
								StatusCode = "Unauthorized"
							elseif p8.StatusCode < 200 or p8.StatusCode >= 400 then
								StatusCode = p8.StatusCode
							end
						else
							StatusCode = "Connection error"
						end
						local Text = nil
						if StatusCode == nil then
							Enabled, Text = pcall(function()
								-- upvalues: HttpService (upval), p8 (copy), v4 (upval), v3 (upval), Locale (upval), Ids (upval), Locales1 (upval)
								local UserUniverseLocalizationSettingValue = HttpService:JSONDecode(p8.Body).userUniverseLocalizationSettingValue
								
								if UserUniverseLocalizationSettingValue == nil then
									v4 = v3
									
									return
								end
								local SettingTargetId = UserUniverseLocalizationSettingValue.settingTargetId
								local SettingType = UserUniverseLocalizationSettingValue.settingType
								
								if SettingTargetId == nil then
									v4 = v3
								end
								if SettingType == "SourceOrTranslation" then
									if SettingTargetId == 1 then
										v4 = Locale
									else
										v4 = v3
									end
								elseif SettingType == "LanguageFamily" then
									if Ids[SettingTargetId] == nil then
										v4 = v3
									else
										v4 = Locales1[Ids[SettingTargetId]]
									end
								elseif SettingType == "SupportedLocale" then
									if Locales1[SettingTargetId] == nil then
										v4 = v3
										
										return
									end
									v4 = Locales1[SettingTargetId]
								end
							end)
						else
							Text = "User Experience Language Setting Get Request: " .. StatusCode
						end
						if not Enabled then
							NewResult:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text3 .. " with error message: " .. Text)
						end
						userExperienceLanguageSettingsCallback(Enabled, Text)
					end)
					
					return
				end
				local Str1: string = Str
				
				if Str1 == nil then
					Str1 = "Execution path did not set earliest error to non-nil value."
				end
				NewResult:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str1)
				createSessionDormantLanguageSwitcherRow()
			end)
		else
			local Str: string = p4
			
			if Str == nil then
				Str = "Execution path did not set earliest error to non-nil value."
			end
			NewResult:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str)
			createSessionDormantLanguageSwitcherRow()
		end
	end
	
	local function localeInformationCallback(p3, p4)
		-- upvalues: RequestInternalResult2 (copy), HttpService (upval), LanguageInfos (copy), List (copy), NewResult (upval), Text2 (copy), RequestInternalResult1 (copy), Locale (ref), Map (upval), Text1 (copy), RequestInternalResult3 (copy), v4 (ref), v3 (copy), Ids (copy), Locales1 (copy), Text3 (copy), userExperienceLanguageSettingsCallback (copy), createSessionDormantLanguageSwitcherRow (copy), experienceSupportedLanguagesCallback (copy)
		if p3 then
			RequestInternalResult2:Start(function(p5, p6)
				-- upvalues: HttpService (upval), LanguageInfos (upval), List (upval), NewResult (upval), Text2 (upval), p4 (ref), p3 (copy), RequestInternalResult1 (upval), Locale (upval), Map (upval), Text1 (upval), RequestInternalResult3 (upval), v4 (upval), v3 (upval), Ids (upval), Locales1 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval), createSessionDormantLanguageSwitcherRow (upval), experienceSupportedLanguagesCallback (upval)
				local Enabled = false
				local StatusCode = nil
				
				if p5 and p6 and p6.StatusCode then
					if p6.StatusCode == 401 then
						StatusCode = "Unauthorized"
					elseif p6.StatusCode < 200 or p6.StatusCode >= 400 then
						StatusCode = p6.StatusCode
					end
				else
					StatusCode = "Connection error"
				end
				local Text = nil
				if StatusCode == nil then
					Enabled, Text = pcall(function()
						-- upvalues: HttpService (upval), p6 (copy), LanguageInfos (upval), List (upval)
						local LanguageCodes = {}
						
						for i, Entry in pairs(HttpService:JSONDecode(p6.Body).data) do
							LanguageCodes[i] = Entry.languageCode
						end
						for _, LanguageCode in LanguageCodes do
							for i1, Value in LanguageInfos do
								if Value.languageCode == LanguageCode then
									table.insert(List, i1)
								end
							end
						end
					end)
				else
					Text = "Experience Supported Language Language Request: " .. StatusCode
				end
				if not Enabled then
					NewResult:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. Text2 .. " with error message: " .. Text)
				end
				if p4 == nil then
					p4 = Text
				end
				local v5 = Enabled and p3
				local Str: string = p4
				experienceSupportedLanguagesCallback(v5, Str)
			end)
		else
			local Str: string = p4
			
			if Str == nil then
				Str = "Execution path did not set earliest error to non-nil value."
			end
			NewResult:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str)
			createSessionDormantLanguageSwitcherRow()
		end
	end
	
	RequestInternalResult:Start(function(p7, p8)
		-- upvalues: HttpService (upval), Map (upval), Ids (copy), LanguageInfos (copy), Locales1 (copy), Locales (copy), NewResult (upval), Text (copy), RequestInternalResult2 (copy), List (copy), Text2 (copy), RequestInternalResult1 (copy), Locale (ref), Text1 (copy), RequestInternalResult3 (copy), v4 (ref), v3 (copy), Text3 (copy), userExperienceLanguageSettingsCallback (copy), createSessionDormantLanguageSwitcherRow (copy)
		local Enabled = false
		local StatusCode = nil
		
		if p7 and p8 and p8.StatusCode then
			if p8.StatusCode == 401 then
				StatusCode = "Unauthorized"
			elseif p8.StatusCode < 200 or p8.StatusCode >= 400 then
				StatusCode = p8.StatusCode
			end
		else
			StatusCode = "Connection error"
		end
		local Text4 = nil
		if StatusCode == nil then
			Enabled, Text4 = pcall(function()
				-- upvalues: HttpService (upval), p8 (copy), Map (upval), Ids (upval), LanguageInfos (upval), Locales1 (upval), Locales (upval)
				for _, Entry in pairs(HttpService:JSONDecode(p8.Body).data) do
					local LanguageCode = Entry.locale.language.languageCode
					local Id = Entry.locale.language.id
					local Name = Entry.locale.language.name
					local Locale = Entry.locale.locale
					local Id1 = Entry.locale.id
					local Name1 = Entry.locale.name
					
					if Map[LanguageCode] == Locale then
						Ids[Id] = Id1
					end
					LanguageInfos[Locale] = {
						localeName = Name1,
						localeId = Id1,
						languageName = Name,
						languageId = Id,
						languageCode = LanguageCode
					}
					Locales1[Id1] = Locale
					Locales[Name1] = Locale
				end
			end)
		else
			Text4 = "Locale Information Request: " .. StatusCode
		end
		if not Enabled then
			NewResult:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. Text .. " with error message: " .. Text4)
		end
		local Text5: string = Text4
		
		if Enabled then
			RequestInternalResult2:Start(function(p9, p10)
				-- upvalues: HttpService (upval), LanguageInfos (upval), List (upval), NewResult (upval), Text2 (upval), Text5 (ref), Enabled (copy), RequestInternalResult1 (upval), Locale (upval), Map (upval), Text1 (upval), RequestInternalResult3 (upval), v4 (upval), v3 (upval), Ids (upval), Locales1 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval), createSessionDormantLanguageSwitcherRow (upval)
				local Enabled1 = false
				local StatusCode = nil
				
				if p9 and p10 and p10.StatusCode then
					if p10.StatusCode == 401 then
						StatusCode = "Unauthorized"
					elseif p10.StatusCode < 200 or p10.StatusCode >= 400 then
						StatusCode = p10.StatusCode
					end
				else
					StatusCode = "Connection error"
				end
				local Text = nil
				if StatusCode == nil then
					Enabled1, Text = pcall(function()
						-- upvalues: HttpService (upval), p10 (copy), LanguageInfos (upval), List (upval)
						local LanguageCodes = {}
						
						for i, Entry in pairs(HttpService:JSONDecode(p10.Body).data) do
							LanguageCodes[i] = Entry.languageCode
						end
						for _, LanguageCode in LanguageCodes do
							for i1, Value in LanguageInfos do
								if Value.languageCode == LanguageCode then
									table.insert(List, i1)
								end
							end
						end
					end)
				else
					Text = "Experience Supported Language Language Request: " .. StatusCode
				end
				if not Enabled1 then
					NewResult:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. Text2 .. " with error message: " .. Text)
				end
				if Text5 == nil then
					Text5 = Text
				end
				local v5 = Enabled1 and Enabled
				local Str: string = Text5
				experienceSupportedLanguagesCallback(v5, Str)
			end)
		else
			local Text6: string = Text5
			
			if Text6 == nil then
				Text6 = "Execution path did not set earliest error to non-nil value."
			end
			NewResult:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Text6)
			createSessionDormantLanguageSwitcherRow()
		end
	end)
end