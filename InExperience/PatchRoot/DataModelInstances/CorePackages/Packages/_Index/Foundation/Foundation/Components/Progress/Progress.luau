-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ProgressBarModule = require(script.Parent.ProgressBar)
local ProgressCircleModule = require(script.Parent.ProgressCircle)
local ProgressShapeModule = require(Foundation.Enums.ProgressShape)
local _ = require(Foundation.Enums.ProgressSize)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Providers.Style.Tokens)
local Config = { testId = "--foundation-progress" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Config (copy), ProgressShapeModule (copy), ReactModule (copy), ProgressCircleModule (copy), DashModule (copy), ProgressBarModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	
	if WithDefaultsModuleResult.shape == ProgressShapeModule.Circle then
		return ReactModule.createElement(ProgressCircleModule, DashModule.join(WithDefaultsModuleResult, { ref = Ref }))
	else
		return ReactModule.createElement(ProgressBarModule, DashModule.join(WithDefaultsModuleResult, { ref = Ref }))
	end
end))