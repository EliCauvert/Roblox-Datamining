-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetGridSizeTagModule = require(Foundation.Utility.getGridSizeTag)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Config = { size = 1, testId = "--foundation-grid--cell" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Config (copy), DashModule (copy), ReactModule (copy), GetGridSizeTagModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	local OmitResult = DashModule.omit(WithDefaultsModuleResult, { "size" })
	
	return ReactModule.createElement(ViewModule, DashModule.assign(OmitResult, {
		tag = table.concat({
			ReactModule.useMemo(function()
				-- upvalues: GetGridSizeTagModule (upval), WithDefaultsModuleResult (copy)
				return GetGridSizeTagModule(WithDefaultsModuleResult.size)
			end, { WithDefaultsModuleResult.size }),
			WithDefaultsModuleResult.tag
		}, " "),
		ref = Ref
	}), WithDefaultsModuleResult.children)
end))