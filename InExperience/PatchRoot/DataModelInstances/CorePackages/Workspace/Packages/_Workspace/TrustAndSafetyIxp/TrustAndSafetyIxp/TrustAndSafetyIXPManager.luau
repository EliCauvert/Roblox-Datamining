-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local TrustAndSafetyIxp = script:FindFirstAncestor("TrustAndSafetyIxp")
local Parent = TrustAndSafetyIxp.Parent
local GetFFlagReportAnythingAnnotationIXPFunction = require(Parent.SharedFlags).GetFFlagReportAnythingAnnotationIXP
local GetFStringReportAnythingAnnotationIXPLayerNameFunction = require(Parent.SharedFlags).GetFStringReportAnythingAnnotationIXPLayerName
local GetFFlagForceReportAnythingAnnotationEnabledModule = require(TrustAndSafetyIxp.Flags.GetFFlagForceReportAnythingAnnotationEnabled)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local NewResult = require(Parent.CoreScriptsInitializer).CoreLogger:new(script.Name)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: IXPServiceWrapper (copy), Module (copy)
	local Data = {
		_initialized = false,
		_ixpInitialized = false,
		_optionalScreenshotEnabled = false,
		_reportAnythingExperienceEnabled = false,
		_reportAnythingAvatarEnabled = false,
		_ixpServiceWrapper = p1 or IXPServiceWrapper,
		_callbacks = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module.getReportAnythingExperienceEnabled(p1)
	-- upvalues: GetFFlagForceReportAnythingAnnotationEnabledModule (copy)
	return if GetFFlagForceReportAnythingAnnotationEnabledModule() then true else p1._reportAnythingExperienceEnabled or p1._optionalScreenshotEnabled
end

function Module.getReportAnythingAvatarEnabled(p1)
	-- upvalues: GetFFlagForceReportAnythingAnnotationEnabledModule (copy)
	return if GetFFlagForceReportAnythingAnnotationEnabledModule() then true else p1._reportAnythingAvatarEnabled or p1._optionalScreenshotEnabled
end

function Module:waitForInitialization(Callback: () -> ())
	if self._ixpInitialized then
		Callback()
	else
		table.insert(self._callbacks, Callback)
	end
end

function Module:initialize()
	-- upvalues: GetFFlagReportAnythingAnnotationIXPFunction (copy), GetFStringReportAnythingAnnotationIXPLayerNameFunction (copy), NewResult (copy)
	if self._initialized then return end
	self._initialized = true
	
	local function invokeCallbacks()
		-- upvalues: self (copy)
		for _, Callback in ipairs(self._callbacks) do
			Callback()
		end
		self._callbacks = {}
	end
	
	if GetFFlagReportAnythingAnnotationIXPFunction() then
		task.spawn(function()
			-- upvalues: self (copy), GetFStringReportAnythingAnnotationIXPLayerNameFunction (upval), NewResult (upval), invokeCallbacks (copy)
			self._ixpServiceWrapper:WaitForInitialization()
			local LayerData = self._ixpServiceWrapper:GetLayerData(GetFStringReportAnythingAnnotationIXPLayerNameFunction())
			
			if LayerData then
				self._optionalScreenshotEnabled = LayerData.OptionalScreenshotEnabled or false
				self._reportAnythingExperienceEnabled = LayerData.OptionalScreenshotExperience or false
				self._reportAnythingAvatarEnabled = LayerData.OptionalScreenshotAvatar or false
			end
			NewResult:debug("RA Optional Screenshot enabled (Avatar and/or Experience) or Select In Scene enabled? Both Avatar and Exp: {}, Exp: {}, Avatar: {}, Select in Scene: {}. Invoking {} callbacks.", self._optionalScreenshotEnabled, self._reportAnythingExperienceEnabled, self._reportAnythingAvatarEnabled, self._selectInSceneEnabled, #self._callbacks)
			self._ixpInitialized = true
			invokeCallbacks()
		end)
	else
		self._ixpInitialized = true
		invokeCallbacks()
	end
end

Module.default = Module.new()

return Module