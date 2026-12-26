-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("InExperienceLocales").Parent
local LocalizationContext = require(Parent.Localization).LocalizationContext
local Signal = require(Parent.AppCommonLib).Signal
local Locales = game:GetService("CoreGui").RobloxGui.Modules.Common:FindFirstChild("Locales")

local function loadTables(Locale)
	-- upvalues: Locales (copy), LocalizationContext (copy)
	if not Locales then
		error("ERROR: Locales tables does not exist")
	end
	local T = {}
	
	for _, ChildName in ipairs((LocalizationContext.getRelevantLanguages(Locale))) do
		local Child = Locales:FindFirstChild(ChildName)
		
		if Child then
			T[ChildName] = require(Child)
		end
	end
	return T
end

local Module = {}
Module.__index = Module

function Module.new(Locale)
	-- upvalues: Signal (copy), LocalizationContext (copy), loadTables (copy), Module (copy)
	local Data = {
		locale = Locale,
		changed = Signal.new(),
		localizationContext = LocalizationContext.new((loadTables(Locale)))
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:SetLocale(Locale)
	-- upvalues: loadTables (copy)
	self.locale = Locale
	self.localizationContext:addTranslations((loadTables(Locale)))
	self.changed:fire()
end

function Module:GetLocale()
	return self.locale
end

function Module:Format(p1, p2)
	if not p1 then
		error("ERROR: NO STRING FOR KEY")
	end
	return (self.localizationContext:getString(self.locale, p1, p2))
end

return Module