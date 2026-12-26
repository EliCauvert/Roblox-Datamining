-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local ControlStateModule = require(Foundation.Enums.ControlState)

function guiStateToStateLayer(Hover): string
	-- upvalues: ControlStateModule (copy)
	return if Hover == ControlStateModule.Pressed then "Press" elseif Hover == ControlStateModule.SelectedPressed then "Press" elseif Hover == ControlStateModule.Hover then "Hover" else "Idle"
end

function stateLayerModeToTokenNamespace(Dark)
	-- upvalues: StateLayerModeModule (copy), ColorNamespaceModule (copy)
	return if Dark == StateLayerModeModule.Default then ColorNamespaceModule.Color elseif Dark == StateLayerModeModule.Inverse then ColorNamespaceModule.Inverse elseif Dark == StateLayerModeModule.Light then ColorNamespaceModule.LightMode elseif Dark == StateLayerModeModule.Dark then ColorNamespaceModule.DarkMode else ColorNamespaceModule.Color
end

return function(p1, p2, p3)
	local GuiStateToStateLayerResult = guiStateToStateLayer(p3)
	
	return p1[stateLayerModeToTokenNamespace(p2)].State[GuiStateToStateLayerResult]
end