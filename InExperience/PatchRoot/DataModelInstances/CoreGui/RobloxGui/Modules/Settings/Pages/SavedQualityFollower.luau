-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Module = {}
Module.__index = Module

function Module.new(_enabler, _slider)
	-- upvalues: Module (copy)
	return (setmetatable({
		_isShowing = false,
		_showCount = 0,
		_enabler = _enabler,
		_slider = _slider
	}, Module))
end

function Module:isShowing()
	return self._isShowing
end

function Module:show(SavedQualitySetting)
	local IsSavedQualitySettingMatch = SavedQualitySetting == Enum.SavedQualitySetting.Automatic
	local SelectedIndex: number = if IsSavedQualitySettingMatch then 1 else 2
	local IsNotSelectedIndexMatch = self._enabler:GetSelectedIndex() ~= SelectedIndex
	local IsNotValueMatch: boolean = not IsSavedQualitySettingMatch and self._slider:GetValue() ~= SavedQualitySetting.Value
	
	if not IsNotSelectedIndexMatch and not IsNotValueMatch then return end
	self._isShowing = true
	self._showCount += 1
	local ShowCount = self._showCount
	
	if IsNotSelectedIndexMatch then
		self._enabler:SetSelectionIndex(SelectedIndex)
	end
	if IsNotValueMatch then
		self._slider:SetValue(SavedQualitySetting.Value)
	end
	task.defer(function()
		-- upvalues: self (copy), ShowCount (copy)
		if self._showCount == ShowCount then
			self._isShowing = false
		end
	end)
end

return Module