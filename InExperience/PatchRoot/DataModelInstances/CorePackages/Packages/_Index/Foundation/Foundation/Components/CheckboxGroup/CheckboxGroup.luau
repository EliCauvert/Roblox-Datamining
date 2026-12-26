-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local InternalInputGroupModule = require(Foundation.Components.InternalInputGroup)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Config = { testId = "--foundation-checkbox-group" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Config (copy), ReactModule (copy), InternalInputGroupModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	
	return ReactModule.createElement(InternalInputGroupModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		legend = WithDefaultsModuleResult.legend,
		size = WithDefaultsModuleResult.size,
		placement = WithDefaultsModuleResult.placement,
		ref = Ref
	}), WithDefaultsModuleResult.children)
end))