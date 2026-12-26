-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local UIManagerModule = require(Parent.UIManager)
local ConstantsModule = require(Parent.Constants)

return function(p1, PanelType)
	-- upvalues: ConstantsModule (copy), UIManagerModule (copy)
	local CameraFixedPanelProp = nil
	local RoactPanelUigroup = ConstantsModule.ROACT_PANEL_UIGROUP_MAP[PanelType]
	
	if RoactPanelUigroup then
		CameraFixedPanelProp = {
			uiGroupElementOffset = ConstantsModule.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[PanelType]
		}
	end
	UIManagerModule.getInstance():registerRoactPanel(PanelType, {
		headScale = 1,
		panelObject = p1.current,
		uiType = ConstantsModule.SpatialUIType.SpatialUIRoact,
		panelType = PanelType,
		panelPositionProps = {
			uiGroup = RoactPanelUigroup,
			cameraFixedPanelProp = CameraFixedPanelProp
		}
	})
end