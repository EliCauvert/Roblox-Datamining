-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local DashModule = require(Parent1.Dash)
local RoduxModule = require(Parent1.Rodux)
local CapturesToastTypeModule = require(Parent.Enums.CapturesToastType)
local ToastDismissedModule = require(Parent.Actions.ToastDismissed)
local ToastTriggeredModule = require(Parent.Actions.ToastTriggered)
local ToastVanishedModule = require(Parent.Actions.ToastVanished)
local _ = require(Parent.Types)

return RoduxModule.createReducer({
	IsDismissed = false,
	ToastConfig = nil,
	ToastType = CapturesToastTypeModule.None
}, {
	[ToastVanishedModule.name] = function(p1, _)
		-- upvalues: CapturesToastTypeModule (copy)
		return if p1.ToastType == CapturesToastTypeModule.None then p1 else {
			IsDismissed = false,
			ToastType = CapturesToastTypeModule.None
		}
	end,
	[ToastDismissedModule.name] = function(p1, _)
		-- upvalues: CapturesToastTypeModule (copy), DashModule (copy)
		if p1.IsDismissed then
			return p1
		elseif p1.ToastType == CapturesToastTypeModule.None then
			return p1
		else
			return DashModule.join(p1, { IsDismissed = true })
		end
	end,
	[ToastTriggeredModule.name] = function(p1, p2)
		-- upvalues: DashModule (copy)
		local ShallowEqualResult = DashModule.shallowEqual(p1.ToastConfig, p2.toastConfig)
		
		return if p1.ToastType == p2.toastType and not p1.IsDismissed and ShallowEqualResult then p1 else {
			IsDismissed = false,
			ToastType = p2.toastType,
			ToastConfig = p2.toastConfig
		}
	end
})