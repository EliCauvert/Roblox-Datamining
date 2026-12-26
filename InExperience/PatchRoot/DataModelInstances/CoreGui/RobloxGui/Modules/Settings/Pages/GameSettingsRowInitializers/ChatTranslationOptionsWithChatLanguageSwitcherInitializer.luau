-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local ChatTranslationOptionsServicesModule = require(script.Parent.ChatTranslationOptionsServices)
local TextChatService = ChatTranslationOptionsServicesModule.TextChatService
local HttpService = ChatTranslationOptionsServicesModule.HttpService
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local GameSettings = ChatTranslationOptionsServicesModule.GameSettings
local Players = ChatTranslationOptionsServicesModule.Players
local LocalPlayer = Players.LocalPlayer
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local NewResult = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local FixChatLanguageSwitcherLabel = game:DefineFastFlag("FixChatLanguageSwitcherLabel", false)
local GetFStringChatTranslationEnabledLocalesModule = require(RobloxGui.Modules.Flags.GetFStringChatTranslationEnabledLocales)
local TextChatServiceSettingsSavedEngineFeature = game:GetEngineFeature("TextChatServiceSettingsSaved")
local FFlagChatTranslationReadsUserGameSettings = require(CorePackages.Workspace.Packages.SharedFlags).FFlagChatTranslationReadsUserGameSettings
local FeatureSettingsHubLanguageSelectionUnavailable = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")

return function(p1, p2, Callback)
	-- upvalues: Url (copy), Players (copy), HttpService (copy), NewResult (copy), FixChatLanguageSwitcherLabel (copy), UtilityModule (copy), RobloxTranslatorModule (copy), FeatureSettingsHubLanguageSelectionUnavailable (copy), GameSettings (copy), LocalPlayer (copy), TextChatService (copy), FFlagChatTranslationReadsUserGameSettings (copy), TextChatServiceSettingsSavedEngineFeature (copy), GetFStringChatTranslationEnabledLocalesModule (copy)
	local Map = { [1] = "en_us" }
	local Config = { en_us = 1 }
	local Names = { "English" }
	local Text = Url.LOCALE_URL .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
	
	local function localeCodeToLanguageCodeMappingCallback(Enabled, Text: string)
		-- upvalues: NewResult (upval), FixChatLanguageSwitcherLabel (upval), p1 (copy), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), p2 (copy), GameSettings (upval), Map (copy), LocalPlayer (upval), TextChatService (upval), Names (copy), Callback (copy), FFlagChatTranslationReadsUserGameSettings (upval), TextChatServiceSettingsSavedEngineFeature (upval)
		if not Enabled then
			if Text == nil then
				Text = "Locales call did not set error message to non-nil value"
			end
			NewResult:warning("GameSettings chat language selector initialization failed to get all required information; defaulting to unavailable for the remainder of this session. Error message: " .. Text)
			
			if FixChatLanguageSwitcherLabel then
				p1.ChatLanguageSelectorFrame, p1.ChatLanguageSelectorLabel, p1.ChatLanguageSelectorMode = UtilityModule:AddNewRow(p1, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Chat.ChatLanguageSelectionLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
			else
				p1.ChatLanguageSelectorFrame, p1.ChatLanguageSelectorLabel, p1.ChatLanguageSelectorMode = UtilityModule:AddNewRow(p1, "Chat Language", "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
			end
			p1.ChatLanguageSelectorFrame.LayoutOrder = p2.ChatLanguageSelectorFrame
		end
		local v1: number? = nil
		local ChatTranslationLocale = GameSettings.ChatTranslationLocale
		
		if ChatTranslationLocale ~= "" then
			for i, Value in Map do
				if Value == ChatTranslationLocale then
					v1 = i
				end
			end
		end
		if ChatTranslationLocale == "" or v1 == nil then
			for i, Value1 in Map do
				if Value1 == LocalPlayer.LocaleId:gsub("-", "_") then
					v1 = i
					TextChatService.ChatTranslationEnabled = true
				end
			end
		end
		if v1 == nil then
			TextChatService.ChatTranslationEnabled = false
			v1 = 1
		else
			GameSettings.ChatTranslationLocale = Map[v1]
		end
		LocalPlayer:SetChatTranslationSettingsLocaleId(Map[v1])
		local Entry = Map[v1]
		
		if FixChatLanguageSwitcherLabel then
			p1.ChatLanguageSelectorFrame, p1.ChatLanguageSelectorLabel, p1.ChatLanguageSelectorMode = UtilityModule:AddNewRow(p1, "Chat Translation Language", "DropDown", Names, v1)
		else
			p1.ChatLanguageSelectorFrame, p1.ChatLanguageSelectorLabel, p1.ChatLanguageSelectorMode = UtilityModule:AddNewRow(p1, "Chat Language", "DropDown", Names, v1)
		end
		p1.ChatLanguageSelectorFrame.LayoutOrder = p2.ChatLanguageSelectorFrame
		p1.ChatLanguageSelectorMode.IndexChanged:connect(function(p3)
			-- upvalues: GameSettings (upval), Map (upval), LocalPlayer (upval), Entry (ref), Callback (upval)
			local ChatTranslationLocale = GameSettings.ChatTranslationLocale
			local Entry1 = Map[p3]
			GameSettings.ChatTranslationLocale = Entry1
			LocalPlayer:SetChatTranslationSettingsLocaleId(Entry1)
			Entry = Entry1
			Callback("chat_translation_locale", ChatTranslationLocale, Entry1)
		end)
		local ChatTranslationToggleEnabled = if FFlagChatTranslationReadsUserGameSettings then GameSettings.ChatTranslationToggleEnabled else TextChatService.ChatTranslationToggleEnabled
		p1.ChatTranslationToggleFrame, p1.ChatTranslationToggleLabel, p1.ChatTranslationToggleEnabler = UtilityModule:AddNewRow(p1, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Chat.TranslationToggleSetting"), "Selector", { "On", "Off" }, if ChatTranslationToggleEnabled then 1 else 2)
		p1.ChatTranslationToggleFrame.LayoutOrder = p2.ChatTranslationToggleFrame
		p1.ChatTranslationToggleEnabler.IndexChanged:connect(function(p3)
			-- upvalues: FFlagChatTranslationReadsUserGameSettings (upval), GameSettings (upval), TextChatService (upval), TextChatServiceSettingsSavedEngineFeature (upval), Callback (upval), Entry (ref)
			local ChatTranslationToggleEnabled = p3 == 1
			local ChatTranslationToggleEnabled1 = if FFlagChatTranslationReadsUserGameSettings then GameSettings.ChatTranslationToggleEnabled else TextChatService.ChatTranslationToggleEnabled
			
			if ChatTranslationToggleEnabled ~= ChatTranslationToggleEnabled1 then
				if TextChatServiceSettingsSavedEngineFeature then
					GameSettings.ChatTranslationToggleEnabled = ChatTranslationToggleEnabled
				else
					TextChatService.ChatTranslationToggleEnabled = ChatTranslationToggleEnabled
				end
				Callback("chat_translation_toggle", ChatTranslationToggleEnabled1, ChatTranslationToggleEnabled, { locale_id = Entry })
			end
		end)
		local ChatTranslationEnabled = if FFlagChatTranslationReadsUserGameSettings then GameSettings.ChatTranslationEnabled else TextChatService.ChatTranslationEnabled
		local A: number = if ChatTranslationEnabled then 1 else 2
		
		if A == 2 then
			p1.ChatLanguageSelectorFrame.Visible = false
			p1.ChatTranslationToggleFrame.Visible = false
		end
		p1.ChatTranslationFrame, p1.ChatTranslationLabel, p1.ChatTranslationEnabler = UtilityModule:AddNewRow(p1, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Chat.TranslationSetting"), "Selector", { "On", "Off" }, A)
		p1.ChatTranslationFrame.LayoutOrder = p2.ChatTranslationFrame
		p1.ChatTranslationEnabler.IndexChanged:connect(function(p3)
			-- upvalues: FFlagChatTranslationReadsUserGameSettings (upval), GameSettings (upval), TextChatService (upval), TextChatServiceSettingsSavedEngineFeature (upval), Callback (upval), LocalPlayer (upval), p1 (upval)
			local ChatTranslationEnabled = p3 == 1
			local ChatTranslationEnabled1 = if FFlagChatTranslationReadsUserGameSettings then GameSettings.ChatTranslationEnabled else TextChatService.ChatTranslationEnabled
			
			if TextChatServiceSettingsSavedEngineFeature then
				GameSettings.ChatTranslationEnabled = ChatTranslationEnabled
			else
				TextChatService.ChatTranslationEnabled = ChatTranslationEnabled
			end
			Callback("chat_translation", ChatTranslationEnabled1, ChatTranslationEnabled, { locale_id = LocalPlayer.LocaleId })
			
			if p3 == 1 then
				p1.ChatLanguageSelectorFrame.Visible = true
				p1.ChatTranslationToggleFrame.Visible = true
			else
				p1.ChatLanguageSelectorFrame.Visible = false
				p1.ChatTranslationToggleFrame.Visible = false
			end
		end)
	end
	
	HttpService:RequestInternal({ Method = "GET", Url = Text }):Start(function(p3, p4)
		-- upvalues: HttpService (upval), GetFStringChatTranslationEnabledLocalesModule (upval), Names (copy), Map (copy), Config (copy), NewResult (upval), Text (copy), localeCodeToLanguageCodeMappingCallback (copy)
		local Enabled = false
		local Str = nil
		
		if p3 then
			if p4.StatusCode == 401 then
				Str = "Locale Code to Language Code Mapping Request: Unauthorized"
			elseif p4.StatusCode < 200 or p4.StatusCode >= 400 then
				Str = "Locale Code to Language Code Mapping Request Status code: " .. p4.StatusCode
			else
				Enabled, Str = pcall(function()
					-- upvalues: HttpService (upval), p4 (copy), GetFStringChatTranslationEnabledLocalesModule (upval), Names (upval), Map (upval), Config (upval)
					local Data = HttpService:JSONDecode(p4.Body)
					local List = {}
					
					for i in GetFStringChatTranslationEnabledLocalesModule():gmatch("([^,]+)") do
						table.insert(List, i)
					end
					local function shouldAddLocaleAsChatTranslationOption(p5): boolean
						-- upvalues: List (copy)
						for _, Value in List do
							if Value == p5 then
								return true
							end
						end
						return false
					end
					
					local Index = 2
					local Flag = nil
					
					for _, Entry in pairs(Data.data) do
						local Locale = Entry.locale.locale
						local Name = Entry.locale.language.name
						
						if Locale == "en_us" then
							Names[1] = Name
							continue
						end
						Flag = false
						
						for _, Value in List do
							if Value == Locale then
								Flag = true
								break
							end
						end
						if Flag then
							table.insert(Names, Name)
							Map[Index] = Locale
							Config[Locale] = Index
							Index += 1
						end
					end
				end)
			end
		else
			Str = "Locale Code to Language Code Mapping Request: Connection error"
		end
		if not Enabled then
			NewResult:warning("GameSettings chat language selector initialization: Failed to get response from Localization API for " .. Text .. " with error message: " .. Str)
		end
		localeCodeToLanguageCodeMappingCallback(Enabled, Str)
	end)
end