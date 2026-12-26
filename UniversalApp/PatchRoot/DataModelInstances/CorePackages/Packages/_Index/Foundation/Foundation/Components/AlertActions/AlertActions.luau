-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ButtonModule = require(Foundation.Components.Button)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LoggerModule = require(Foundation.Utility.Logger)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local MaxActionCount = require(script.Parent.AlertConstants).MAX_ACTION_COUNT
local Config = { testId = "--foundation-alert-actions" }

return ReactModule.memo(function(p1)
	-- upvalues: WithDefaultsModule (copy), Config (copy), ReactModule (copy), MaxActionCount (copy), LoggerModule (copy), DashModule (copy), InputSizeModule (copy), ButtonModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	ReactModule.useEffect(function()
		-- upvalues: WithDefaultsModuleResult (copy), MaxActionCount (upval), LoggerModule (upval)
		if WithDefaultsModuleResult.actions and MaxActionCount < #WithDefaultsModuleResult.actions then
			LoggerModule:warning(`Alert components only support up to {MaxActionCount} actions`)
		end
	end, { WithDefaultsModuleResult.actions })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), MaxActionCount (upval), DashModule (upval), InputSizeModule (upval), ReactModule (upval), ButtonModule (upval)
		if not WithDefaultsModuleResult.actions or #WithDefaultsModuleResult.actions <= 0 then
			return nil
		end
		local Elements = {}
		
		for LayoutOrder, Action in WithDefaultsModuleResult.actions do
			if MaxActionCount < LayoutOrder then break end
			local JoinResult = DashModule.join(Action, {
				LayoutOrder = LayoutOrder,
				size = InputSizeModule.Small,
				testId = `{WithDefaultsModuleResult.testId}--action-{LayoutOrder}`
			})
			Elements["ActionButton" .. LayoutOrder] = ReactModule.createElement(ButtonModule, JoinResult)
		end
		return Elements
	end, {
		WithDefaultsModuleResult.actions,
		WithDefaultsModuleResult.testId
	})
	
	if UseMemoResult then
		return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = WithDefaultsModuleResult.tag or "auto-xy row gap-small",
			padding = WithDefaultsModuleResult.padding
		}), UseMemoResult)
	else
		return nil
	end
end)