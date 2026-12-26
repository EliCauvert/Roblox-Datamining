-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local StarterGui = game:GetService("StarterGui")
local LifecycleModule = require(script.Parent.Lifecycle)
local FeatureNameModule = require(script.Parent.FeatureName)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy), StarterGui (copy), LifecycleModule (copy)
	local Meta = setmetatable({}, Module)
	local v1 = nil
	local CoreGuiType = nil
	
	if p1 then
		CoreGuiType = p1.coreGuiType
		v1 = {
			defaultVisible = p1.defaultVisible or false,
			defaultEnabled = if CoreGuiType then StarterGui:GetCoreGuiEnabled(CoreGuiType) else p1.defaultEnabled or false
		}
	end
	local NewLifecycle = LifecycleModule.new(v1)
	Meta.lifecycle = NewLifecycle
	
	if CoreGuiType then
		Meta._coreGuiConnection = StarterGui.CoreGuiChangedSignal:Connect(function(CoreGuiType1, Enabled)
			-- upvalues: CoreGuiType (ref), NewLifecycle (copy)
			if CoreGuiType1 == CoreGuiType or CoreGuiType1 == Enum.CoreGuiType.All then
				NewLifecycle.setEnabled(Enabled)
			end
		end)
	end
	return Meta
end

function Module:dispose()
	if self._coreGuiConnection then
		self._coreGuiConnection:Disconnect()
		self._coreGuiConnection = nil
	end
	self.lifecycle:dispose()
end

local NewResults = {}

return {
	FeatureName = FeatureNameModule,
	registerLifecycle = function(Key, p1)
		-- upvalues: NewResults (copy), Module (copy)
		assert(not NewResults[Key], `Feature "{Key}" already has a registered lifecycle`)
		local NewModule = Module.new(p1)
		NewResults[Key] = NewModule
		
		return NewModule
	end,
	getFeature = function(p1)
		-- upvalues: NewResults (copy)
		return NewResults[p1]
	end,
	getVisibility = function(p1)
		-- upvalues: NewResults (copy)
		local NewResult = NewResults[p1]
		
		if NewResult then
			return NewResult.lifecycle.getVisible(false)
		else
			return false
		end
	end,
	setVisibility = function(p1, p2)
		-- upvalues: NewResults (copy)
		local NewResult = NewResults[p1]
		
		if NewResult then
			NewResult.lifecycle.setVisible(p2)
		end
	end,
	toggleVisibility = function(p1)
		-- upvalues: NewResults (copy)
		local NewResult = NewResults[p1]
		
		if NewResult then
			NewResult.lifecycle.setVisible(not NewResult.lifecycle.getVisible(false))
		end
	end,
	setEnabled = function(p1, p2)
		-- upvalues: NewResults (copy)
		local NewResult = NewResults[p1]
		
		if NewResult then
			NewResult.lifecycle.setEnabled(p2)
		end
	end,
	onVisibilityChanged = function(p1, p2)
		-- upvalues: NewResults (copy)
		local NewResult = NewResults[p1]
		
		if NewResult then
			return NewResult.lifecycle:onVisibilityChanged(p2)
		else
			return function() end
		end
	end,
	onEnabledChanged = function(p1, p2)
		-- upvalues: NewResults (copy)
		local NewResult = NewResults[p1]
		
		if NewResult then
			return NewResult.lifecycle:onEnabledChanged(p2)
		else
			return function() end
		end
	end
}