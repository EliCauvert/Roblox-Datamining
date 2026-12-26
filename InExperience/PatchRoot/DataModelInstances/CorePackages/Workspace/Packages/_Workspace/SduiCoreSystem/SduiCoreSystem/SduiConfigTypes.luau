-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local TModule = require(Parent.t)
local CryoModule = require(Parent.Cryo)
local _ = require(SduiCoreSystem.SduiErrors)
local _ = require(SduiCoreSystem.SduiComponentType)
local ConditionalPropsInterface = require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes).ConditionalPropsInterface
local ActionInterface = {
	actionType = TModule.string,
	actionParams = TModule.optional(TModule.table),
	telemetryHandler = TModule.optional(TModule.string),
	skipUnifiedLogging = TModule.optional(TModule.boolean)
}
local Metatable = {
	componentType = TModule.string,
	props = TModule.optional(TModule.table),
	templateKey = TModule.optional(TModule.string),
	analyticsData = TModule.optional(TModule.table),
	children = TModule.optional(TModule.table),
	conditionalProps = TModule.optional(TModule.array(TModule.interface(ConditionalPropsInterface))),
	feedItemKey = TModule.optional(TModule.string),
	__processed = TModule.optional(TModule.boolean),
	__isClientBinding = TModule.optional(TModule.boolean),
	__usageRecorded = TModule.optional(TModule.boolean)
}

return {
	ActionInterface = ActionInterface,
	UiComponentInterface = Metatable,
	SduiTemplateInterface = CryoModule.Dictionary.join(Metatable, { componentType = TModule.optional(TModule.string) })
}