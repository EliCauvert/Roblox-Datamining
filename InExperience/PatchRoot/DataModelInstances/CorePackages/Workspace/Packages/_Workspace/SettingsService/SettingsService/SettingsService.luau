-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local LocalizationService = game:GetService("LocalizationService")
local SignalsModule = require(Parent1.Signals)
local _ = require(Parent.Types)
local SettingEnumModule = require(Parent.SettingEnum)
local ValueChangedSignalModule = require(Parent.ValueChangedSignal)
local Localization = require(Parent1.InExperienceLocales).Localization
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: LocalizationService (copy), Localization (copy), Module (copy)
	return (setmetatable({
		_localization = Localization.new(LocalizationService.RobloxLocaleId),
		_settings = {},
		_signals = {},
		_disposables = {}
	}, Module))
end

function Module:registerSetting(RegisterDropdownResult)
	-- upvalues: SignalsModule (copy), SettingEnumModule (copy)
	self._disposables[RegisterDropdownResult.id] = {}
	
	if RegisterDropdownResult.alreadyLocalized == nil then
		RegisterDropdownResult.alreadyLocalized = true
	end
	local Signal, Signal2 = SignalsModule.createSignal(true)
	
	if RegisterDropdownResult.onAvailabilityChanged then
		table.insert(self._disposables[RegisterDropdownResult.id], SignalsModule.createEffect(function(p1)
			-- upvalues: Signal (copy), RegisterDropdownResult (copy)
			RegisterDropdownResult.onAvailabilityChanged((Signal(p1)))
		end))
	end
	if RegisterDropdownResult.initialAvailability ~= nil then
		Signal2(RegisterDropdownResult.initialAvailability)
	end
	local Signal1, Signal2_1 = SignalsModule.createSignal(true)
	
	if RegisterDropdownResult.onVisibilityChanged then
		table.insert(self._disposables[RegisterDropdownResult.id], SignalsModule.createEffect(function(p1)
			-- upvalues: Signal1 (copy), RegisterDropdownResult (copy)
			RegisterDropdownResult.onVisibilityChanged((Signal1(p1)))
		end))
	end
	if RegisterDropdownResult.initialVisibility ~= nil then
		Signal2_1(RegisterDropdownResult.initialVisibility)
	end
	self._signals[RegisterDropdownResult.id] = {
		availability = Signal,
		setAvailability = Signal2,
		visibility = Signal1,
		setVisibility = Signal2_1
	}
	RegisterDropdownResult.subscribeAvailable = Signal
	RegisterDropdownResult.subscribeVisible = Signal1
	
	if not RegisterDropdownResult.alreadyLocalized then
		RegisterDropdownResult.label = self:_updateLocalization(RegisterDropdownResult.label)
		RegisterDropdownResult.description = self:_updateLocalization(RegisterDropdownResult.description)
	end
	local RegisterDropdownResult1 = RegisterDropdownResult
	
	if RegisterDropdownResult1.field_type == SettingEnumModule.Selector then
		RegisterDropdownResult1 = self:_registerSelector(RegisterDropdownResult1)
	elseif RegisterDropdownResult1.field_type == SettingEnumModule.Slider then
		RegisterDropdownResult1 = self:_registerSlider(RegisterDropdownResult1)
	elseif RegisterDropdownResult1.field_type == SettingEnumModule.Dropdown then
		RegisterDropdownResult1 = self:_registerDropdown(RegisterDropdownResult1)
	elseif RegisterDropdownResult1.field_type == SettingEnumModule.TextButton then
		RegisterDropdownResult1 = self:_registerTextButton(RegisterDropdownResult1)
	elseif RegisterDropdownResult1.field_type == SettingEnumModule.Toggle then
		RegisterDropdownResult1 = self:_registerToggle(RegisterDropdownResult1)
	else
		error(tostring(RegisterDropdownResult1.field_type) .. " is not a valid field_type")
	end
	self._settings[RegisterDropdownResult1.id] = RegisterDropdownResult1
	
	return RegisterDropdownResult1
end

function Module:setting(Text)
	if not self._settings[Text] then
		error("No setting registered with id: " .. Text)
	end
	return self._settings[Text]
end

function Module:updateSetting(Text, p1)
	assert(typeof(self:setting(Text)) == "table", "No setting registered with id: " .. Text)
	
	if p1.available ~= nil then
		self._signals[Text].setAvailability(p1.available)
	end
	if p1.visible ~= nil then
		self._signals[Text].setVisibility(p1.visible)
	end
end

function Module:disconnect()
	for _, Disposable in self._disposables do
		for _, Value in Disposable do
			Value()
		end
	end
	self._disposables = {}
	self._signals = {}
	self._settings = {}
end

function Module:_updateLocalization(Placeholder)
	if Placeholder == nil then
		return nil
	end
	local Localization = self._localization
	
	if typeof(Placeholder) == "string" then
		return Localization:Format(Placeholder)
	else
		return Localization:Format(Placeholder.key, Placeholder.args)
	end
end

function Module:_registerToggle(RegisterDropdownResult)
	return RegisterDropdownResult
end

function Module:_registerOptions(AlreadyLocalized, Options)
	for _, Option in ipairs(Options) do
		if not AlreadyLocalized then
			Option.text = self:_updateLocalization(Option.text)
		end
		local NoInitialAvailability = Option.initialAvailability == nil or Option.initialAvailability
		
		if Option.onAvailabilityChanged then
			Option.onAvailabilityChanged(NoInitialAvailability)
		end
	end
	return Options
end

function Module:_registerSlider(RegisterDropdownResult)
	if not RegisterDropdownResult.alreadyLocalized then
		RegisterDropdownResult.sliderLeftLabel = self:_updateLocalization(RegisterDropdownResult.sliderLeftLabel)
		RegisterDropdownResult.sliderRightLabel = self:_updateLocalization(RegisterDropdownResult.sliderRightLabel)
	end
	return RegisterDropdownResult
end

function Module:_registerTextButton(RegisterDropdownResult)
	if not RegisterDropdownResult.alreadyLocalized then
		RegisterDropdownResult.text = self:_updateLocalization(RegisterDropdownResult.text)
	end
	return RegisterDropdownResult
end

function Module:_registerDropdown(RegisterDropdownResult)
	-- upvalues: ValueChangedSignalModule (copy)
	if not RegisterDropdownResult.alreadyLocalized then
		RegisterDropdownResult.placeholder = self:_updateLocalization(RegisterDropdownResult.placeholder)
	end
	RegisterDropdownResult.onMenuOpenChange = RegisterDropdownResult.onMenuOpenChange or ValueChangedSignalModule.new(nil)
	RegisterDropdownResult.options = self:_registerOptions(RegisterDropdownResult.alreadyLocalized, RegisterDropdownResult.options)
	
	return RegisterDropdownResult
end

function Module:_registerSelector(RegisterDropdownResult)
	if not RegisterDropdownResult.alreadyLocalized then
		RegisterDropdownResult.placeholder = self:_updateLocalization(RegisterDropdownResult.placeholder)
	end
	RegisterDropdownResult.options = self:_registerOptions(RegisterDropdownResult.alreadyLocalized, RegisterDropdownResult.options)
	
	return RegisterDropdownResult
end

return Module