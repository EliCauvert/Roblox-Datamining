-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("ExpChat").Parent.React)
local _ = require(script.Parent.Constants)
local UseLayoutModeModule = require(script.Parent.useLayoutMode)
local UsePresetSurfaceAvailableModule = require(script.Parent.usePresetSurfaceAvailable)

return ReactModule.memo(function(p1)
	-- upvalues: UsePresetSurfaceAvailableModule (copy), UseLayoutModeModule (copy), ReactModule (copy)
	local UsePresetSurfaceAvailableModuleResult = UsePresetSurfaceAvailableModule(p1.targetTextChannel)
	local UseLayoutModeModuleResult = UseLayoutModeModule()
	
	if not UsePresetSurfaceAvailableModuleResult then
		return nil
	elseif p1.layoutMode == nil or UseLayoutModeModuleResult == p1.layoutMode then
		return ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
	else
		return nil
	end
end)