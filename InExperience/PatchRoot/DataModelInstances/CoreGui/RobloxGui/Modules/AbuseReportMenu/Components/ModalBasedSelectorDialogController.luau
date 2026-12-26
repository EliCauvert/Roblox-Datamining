-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local ModalBaseSelectorDialogModule = require(AbuseReportMenu.Components.ModalBaseSelectorDialog)
local FFlagHideShortcutsOnReportDropdownModule = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local IsSpatialFunction = nil
local UIManager = nil
local PanelType = nil

if IsInExperienceUIVREnabled then
	IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
	local VrSpatialUiModule = require(CorePackages.Workspace.Packages.VrSpatialUi)
	UIManager = VrSpatialUiModule.UIManager
	PanelType = VrSpatialUiModule.Constants.PanelType
end
local ModalSelectorConfig = {
	modalSelectorHandle = nil,
	modalSelectorFrame = nil,
	modalSelectorScreenGui = nil
}

return {
	mountModalSelector = function(ViewportHeight, ViewportWidth, CellData, OnSelect, OnClose, Callback: () -> ())
		-- upvalues: GuiService (copy), IsInExperienceUIVREnabled (copy), IsSpatialFunction (ref), UIManager (ref), PanelType (ref), ModalSelectorConfig (copy), CoreGui (copy), ConstantsModule (copy), FFlagHideShortcutsOnReportDropdownModule (copy), RoactModule (copy), ModalBaseSelectorDialogModule (copy)
		local GuiInset, _ = GuiService:GetGuiInset()
		
		if IsInExperienceUIVREnabled and IsSpatialFunction() then
			local PanelObject = UIManager.getInstance():getPanelObject(PanelType.MoreMenu)
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Position = UDim2.new(0, 0, 0, 0)
			Frame.Size = UDim2.new(1, 0, 1, 0)
			Frame.ZIndex = 10
			Frame.Parent = PanelObject
			ModalSelectorConfig.modalSelectorFrame = Frame
		elseif not ModalSelectorConfig.modalSelectorScreenGui then
			local ModalSelectorDialogGui = Instance.new("ScreenGui")
			ModalSelectorDialogGui.Name = "ModalSelectorDialogGui"
			ModalSelectorDialogGui.DisplayOrder = 7
			ModalSelectorDialogGui.Enabled = true
			ModalSelectorDialogGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			ModalSelectorDialogGui.Parent = CoreGui:FindFirstChild(ConstantsModule.AbuseReportMenuPlaceholderFrame, true)
			ModalSelectorConfig.modalSelectorScreenGui = ModalSelectorDialogGui
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Position = UDim2.new(0, 0, 0, -GuiInset.Y)
			Frame.Size = UDim2.new(1, 0, 1, GuiInset.Y)
			Frame.Parent = ModalSelectorConfig.modalSelectorScreenGui
			ModalSelectorConfig.modalSelectorFrame = Frame
		end
		if FFlagHideShortcutsOnReportDropdownModule and Callback ~= nil then
			Callback()
		end
		ModalSelectorConfig.modalSelectorHandle = RoactModule.mount(RoactModule.createElement(ModalBaseSelectorDialogModule, {
			isShown = true,
			cellData = CellData,
			viewportHeight = ViewportHeight,
			viewportWidth = ViewportWidth,
			onSelect = OnSelect,
			onClose = OnClose
		}), ModalSelectorConfig.modalSelectorFrame, "ModalSelectorDialog")
	end,
	unmountModalSelector = function()
		-- upvalues: ModalSelectorConfig (copy), RoactModule (copy), IsInExperienceUIVREnabled (copy)
		if ModalSelectorConfig.modalSelectorHandle ~= nil then
			RoactModule.unmount(ModalSelectorConfig.modalSelectorHandle)
			ModalSelectorConfig.modalSelectorHandle = nil
		end
		if IsInExperienceUIVREnabled then
			if ModalSelectorConfig.modalSelectorFrame ~= nil then
				ModalSelectorConfig.modalSelectorFrame.Parent = nil
				ModalSelectorConfig.modalSelectorFrame = nil
			end
			if ModalSelectorConfig.modalSelectorScreenGui ~= nil then
				ModalSelectorConfig.modalSelectorScreenGui = nil
			end
		elseif ModalSelectorConfig.modalSelectorScreenGui ~= nil then
			ModalSelectorConfig.modalSelectorFrame.Parent = nil
			ModalSelectorConfig.modalSelectorFrame = nil
			ModalSelectorConfig.modalSelectorScreenGui = nil
		end
	end
}