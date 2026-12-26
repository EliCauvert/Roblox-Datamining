-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local _ = require(AmpV2Wizard.Types)
local ComponentRegistryModule = require(AmpV2Wizard.ComponentRegistry)

return function(Target, Flow, Surface, p1, ExtraProps)
	-- upvalues: ComponentRegistryModule (copy)
	return {
		target = Target,
		flow = Flow,
		surface = Surface,
		client = {
			clientCapabilities = ComponentRegistryModule.capabilities(p1)
		},
		extraProps = ExtraProps
	}
end