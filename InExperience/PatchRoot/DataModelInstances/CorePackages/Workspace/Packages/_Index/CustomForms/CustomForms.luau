-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local RegisterCustomFormsModule = require(script.Sdui.registerCustomForms)

return {
	["jest.config"] = script["jest.config"],
	registerCustomFormActions = RegisterCustomFormsModule.registerCustomFormActions,
	registerCustomFormComponents = RegisterCustomFormsModule.registerCustomFormComponents,
	getSduiCustomFormVerticalRegistry = require(script.Sdui.getSduiCustomFormVerticalRegistry)
}