-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UseCoreActionBindModule = require(script.Parent.useCoreActionBind)
local SelectionInputsModule = require(script.Parent.SelectionInputs)

return function(p1)
	-- upvalues: UseCoreActionBindModule (copy), SelectionInputsModule (copy)
	UseCoreActionBindModule({
		enabled = p1.enabled,
		active = p1.active,
		actionNamePrefix = p1.actionNamePrefix,
		inputs = SelectionInputsModule.Activate,
		onAction = p1.onAction,
		shouldBind = p1.shouldBind,
		rebindSignal = p1.rebindSignal,
		contextActionService = p1.contextActionService
	})
end