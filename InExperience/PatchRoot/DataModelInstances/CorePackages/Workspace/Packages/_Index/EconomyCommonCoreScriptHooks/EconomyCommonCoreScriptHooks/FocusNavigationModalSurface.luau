-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("EconomyCommonCoreScriptHooks").Parent
local ReactModule = require(Parent.React)
local FocusNavigableSurfaceIdentifierEnum = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceIdentifierEnum
local UseFocusNavigationSurfaceModule = require(script.Parent.useFocusNavigationSurface)

return function(p1)
	-- upvalues: UseFocusNavigationSurfaceModule (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy)
	local UseFocusNavigationSurfaceModuleResult = UseFocusNavigationSurfaceModule({
		selectionGroupName = p1.selectionGroupName,
		focusNavigableSurfaceIdentifier = if p1.surfaceIdentifier then p1.surfaceIdentifier else FocusNavigableSurfaceIdentifierEnum.CentralOverlay
	})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = UseFocusNavigationSurfaceModuleResult,
		Size = UDim2.fromScale(1, 1),
		SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
		SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
		SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
		SelectionBehaviorUp = Enum.SelectionBehavior.Stop
	}, p1.children)
end