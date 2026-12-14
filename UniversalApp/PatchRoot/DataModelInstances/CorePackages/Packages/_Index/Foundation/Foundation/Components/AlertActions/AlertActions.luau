local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local MAXACTIONCOUNT = require(script.Parent.AlertConstants).MAX_ACTION_COUNT
local config = { testId = "--foundation-alert-actions" }

local function AlertActions(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), MAXACTIONCOUNT (copy), LoggerModule (copy), ReactModule (copy), DashModule (copy), InputSizeModule (copy), ButtonModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(6)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local Actions = WithDefaultsModuleResult.actions
	local CResultEntry: () -> () = CResult[2]
	local CResultEntry1 = CResult[3]
	
	if CResult[1] ~= Actions then
		CResultEntry = function()
			-- upvalues: WithDefaultsModuleResult1 (ref), MAXACTIONCOUNT (upval), LoggerModule (upval)
			if WithDefaultsModuleResult1.actions and MAXACTIONCOUNT < #WithDefaultsModuleResult1.actions then
				LoggerModule:warning(`Alert components only support up to {MAXACTIONCOUNT} actions`)
			end
		end
		
		CResultEntry1 = { WithDefaultsModuleResult1.actions }
		CResult[1] = Actions
		CResult[2] = CResultEntry
		CResult[3] = CResultEntry1
	end
	ReactModule.useEffect(CResultEntry, CResultEntry1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), MAXACTIONCOUNT (upval), DashModule (upval), InputSizeModule (upval), ReactModule (upval), ButtonModule (upval)
		if not WithDefaultsModuleResult1.actions or #WithDefaultsModuleResult1.actions <= 0 then
			return nil
		end
		local Elements = {}
		
		for LayoutOrder, action in WithDefaultsModuleResult1.actions do
			if MAXACTIONCOUNT < LayoutOrder then break end
			Elements["ActionButton" .. LayoutOrder] = ReactModule.createElement(ButtonModule, (DashModule.join(action, {
				LayoutOrder = LayoutOrder,
				size = InputSizeModule.Small,
				testId = `{WithDefaultsModuleResult1.testId}--action-{LayoutOrder}`
			})))
		end
		return Elements
	end, {
		WithDefaultsModuleResult1.actions,
		WithDefaultsModuleResult1.testId
	})
	
	if not UseMemoResult then
		return nil
	end
	local CResultEntry2 = CResult[6]
	
	if CResult[4] ~= WithDefaultsModuleResult or CResult[5] ~= UseMemoResult then
		CResultEntry2 = ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult1, {
			tag = WithDefaultsModuleResult1.tag or "auto-xy row gap-small",
			padding = WithDefaultsModuleResult1.padding
		}), UseMemoResult)
		CResult[4] = WithDefaultsModuleResult
		CResult[5] = UseMemoResult
		CResult[6] = CResultEntry2
	end
	return CResultEntry2
end

ReactCompilerRuntimeModule.am(AlertActions, true)

return ReactModule.memo(AlertActions)