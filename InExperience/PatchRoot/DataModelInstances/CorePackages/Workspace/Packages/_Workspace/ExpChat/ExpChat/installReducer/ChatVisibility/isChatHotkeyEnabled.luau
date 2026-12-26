-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatInputBarConfigurationEnabledModule = require(Actions.ChatInputBarConfigurationEnabled)
local SetCoreGuiEnabledChangedModule = require(Actions.SetCoreGuiEnabledChanged)
local ClientAppLoaded = ExpChatSharedModule.Actions.ClientAppLoaded
local DevTextBoxEnabledChangedModule = require(Actions.DevTextBoxEnabledChanged)
local FFlagExpChatFixDevTextBoxResetModule = require(ExpChat.Flags.FFlagExpChatFixDevTextBoxReset)

return RoduxModule.createReducer({
	_propertyEnabled = true,
	_coreGuiEnabled = true,
	_devTextBoxEnabled = false,
	value = true
}, {
	[ChatInputBarConfigurationEnabledModule.name] = function(p1, p2)
		-- upvalues: FFlagExpChatFixDevTextBoxResetModule (copy), Dictionary (copy)
		return Dictionary.join(p1, {
			_propertyEnabled = p2.enabled,
			value = if FFlagExpChatFixDevTextBoxResetModule then p1._coreGuiEnabled and (p2.enabled or p1._devTextBoxEnabled) else p1._coreGuiEnabled and (not p1._devTextBoxEnabled and p2.enabled)
		})
	end,
	[SetCoreGuiEnabledChangedModule.name] = function(p1, p2)
		-- upvalues: FFlagExpChatFixDevTextBoxResetModule (copy), Dictionary (copy)
		return Dictionary.join(p1, {
			_coreGuiEnabled = p2.enabled,
			value = if FFlagExpChatFixDevTextBoxResetModule then p2.enabled and (p1._propertyEnabled or p1._devTextBoxEnabled) else p1._propertyEnabled and (not p1._devTextBoxEnabled and p2.enabled)
		})
	end,
	[DevTextBoxEnabledChangedModule.name] = function(p1, p2)
		-- upvalues: FFlagExpChatFixDevTextBoxResetModule (copy), Dictionary (copy)
		return Dictionary.join(p1, {
			_devTextBoxEnabled = p2.enabled,
			value = if FFlagExpChatFixDevTextBoxResetModule then p1._coreGuiEnabled and (p1._propertyEnabled or p2.enabled) else p1._coreGuiEnabled and p2.enabled
		})
	end,
	[ClientAppLoaded.name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.join(p1, {
			_coreGuiEnabled = p2.isChatCoreGuiEnabled,
			value = if p1._propertyEnabled then p2.isChatCoreGuiEnabled else p1._devTextBoxEnabled and p2.isChatCoreGuiEnabled
		})
	end
})