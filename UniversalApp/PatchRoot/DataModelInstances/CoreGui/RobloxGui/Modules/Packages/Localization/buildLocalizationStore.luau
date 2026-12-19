local Parent = script:FindFirstAncestor("Localization").Parent
local SignalsModule = require(Parent.Signals)
local TranslateModule = require(script.Parent.translate)
local LocalizationErrorsModule = require(script.Parent.Generated.LocalizationErrors)
local Localization = require(Parent.Host.createLogger)("Localization")
local list = { "server", "pages", "bundled" }

return function(Bundled)
	-- upvalues: SignalsModule (copy), list (copy), TranslateModule (copy), Localization (copy), LocalizationErrorsModule (copy)
	local LocalizationService = game:GetService("LocalizationService")
	local Signal, Signal2 = SignalsModule.createSignal(LocalizationService.RobloxLocaleId)
	local config = { bundled = Bundled }
	local t = {}
	local T = {}
	local Flag = false
	
	local function languageOf(Key)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(0)
			Entry = {
				tables = {},
				loaded = {},
				getVersion = Signal,
				setVersion = Signal2
			}
			t[Key] = Entry
		end
		return Entry
	end
	
	local function _(p1)
		p1.setVersion(p1.getVersion(false) + 1)
	end
	
	local function lookup(p1, p2)
		-- upvalues: Flag (ref), languageOf (copy), list (upval), config (copy)
		Flag = true
		local LanguageOfResult = languageOf(p1)
		local TableEntry = nil
		
		for _, value in list do
			local Entry = config[value]
			
			if Entry and not LanguageOfResult.loaded[value] then
				LanguageOfResult.loaded[value] = true
				LanguageOfResult.tables[value] = Entry(p1)
			end
			local Table1 = LanguageOfResult.tables[value]
			TableEntry = Table1 and Table1[p2]
			
			if TableEntry ~= nil then
				return TableEntry
			end
		end
		return nil
	end
	
	local _ = function(p3, List)
		-- upvalues: languageOf (copy)
		local LanguageOfResult = languageOf(p3)
		local Server = LanguageOfResult.tables.server or {}
		LanguageOfResult.tables.server = Server
		
		for i, value in List do
			Server[i] = value
		end
	end
	
	local Connection = LocalizationService:GetPropertyChangedSignal("RobloxLocaleId"):Connect(function()
		-- upvalues: T (ref), languageOf (copy), Signal2 (copy), LocalizationService (copy)
		local T1 = T
		T = {}
		
		for i, value in T1 do
			local LanguageOfResult = languageOf(i)
			local Server = LanguageOfResult.tables.server or {}
			LanguageOfResult.tables.server = Server
			
			for i1, value1 in value do
				Server[i1] = value1
			end
			local LanguageOfResult1 = languageOf(i)
			LanguageOfResult1.setVersion(LanguageOfResult1.getVersion(false) + 1)
		end
		Signal2(LocalizationService.RobloxLocaleId)
	end)
	local v1 = nil
	
	return {
		getLocaleId = Signal,
		getStringsVersion = function(p4)
			-- upvalues: v1 (ref), SignalsModule (upval), Signal (copy), TranslateModule (upval), languageOf (copy)
			local V18 = v1 or SignalsModule.createComputed(function(p5): string
				-- upvalues: Signal (upval), TranslateModule (upval), languageOf (upval)
				local SignalResult = Signal(p5)
				local List = { SignalResult }
				
				for _, value in TranslateModule.getRelevantLanguages(SignalResult) do
					table.insert(List, (tostring(languageOf(value).getVersion(p5))))
				end
				return table.concat(List, ":")
			end)
			v1 = V18
			
			return V18(p4)
		end,
		getText = function(p5, p6)
			-- upvalues: Signal (copy), TranslateModule (upval), languageOf (copy), lookup (copy)
			return function(p7)
				-- upvalues: Signal (upval), TranslateModule (upval), languageOf (upval), lookup (upval), p5 (copy), p6 (copy)
				local SignalResult = Signal(p7)
				
				for _, value in TranslateModule.getRelevantLanguages(SignalResult) do
					languageOf(value).getVersion(p7)
				end
				return TranslateModule.translate(lookup, SignalResult, p5, p6)
			end
		end,
		addStrings = function(Key, List)
			-- upvalues: Flag (ref), languageOf (copy), T (ref)
			if Flag then
				local Entry = T[Key] or {}
				T[Key] = Entry
				
				for i1, value1 in List do
					Entry[i1] = value1
				end
				return
			else
				local LanguageOfResult = languageOf(Key)
				local Server = LanguageOfResult.tables.server or {}
				LanguageOfResult.tables.server = Server
				
				for i, value in List do
					Server[i] = value
				end
			end
		end,
		removeStrings = function(Key)
			-- upvalues: Flag (ref), Localization (upval), LocalizationErrorsModule (upval), T (ref), config (copy), t (copy)
			if Key == "server" then
				if Flag then
					Localization.warning("Server strings can only be removed before the first read; overrides apply at app start or on a language change.")
					LocalizationErrorsModule.report("removeStrings", "Server strings can only be removed before the first read; overrides apply at app start or on a language change.", { source = "localization" })
					
					return
				end
				T = {}
			end
			config[Key] = nil
			
			for _, value in t do
				if value.tables[Key] ~= nil then
					value.tables[Key] = nil
					value.loaded[Key] = nil
					value.setVersion(value.getVersion(false) + 1)
				end
			end
		end,
		registerSource = function(Key, p7)
			-- upvalues: config (copy), t (copy)
			config[Key] = p7
			
			for _, value in t do
				if value.loaded[Key] then
					value.loaded[Key] = nil
					value.tables[Key] = nil
					value.setVersion(value.getVersion(false) + 1)
				end
			end
		end,
		dispose = function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	}
end