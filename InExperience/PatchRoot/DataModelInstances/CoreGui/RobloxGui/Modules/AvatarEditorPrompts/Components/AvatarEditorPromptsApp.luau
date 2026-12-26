-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local RoactGamepadModule = require(CorePackages.Packages.RoactGamepad)
local TModule = require(CorePackages.Packages.t)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local ConnectionModule = require(script.Parent.Connection)
local Prompts = script.Parent.Prompts
local AllowInventoryReadAccessPromptModule = require(Prompts.AllowInventoryReadAccessPrompt)
local SaveAvatarPromptModule = require(Prompts.SaveAvatarPrompt)
local SaveAvatarTimeoutPromptModule = require(Prompts.SaveAvatarTimeoutPrompt)
local CreateOutfitPromptModule = require(Prompts.CreateOutfitPrompt)
local EnterOutfitNamePromptModule = require(Prompts.EnterOutfitNamePrompt)
local SetFavoritePromptModule = require(Prompts.SetFavoritePrompt)
local DeleteOutfitPromptModule = require(Prompts.DeleteOutfitPrompt)
local RenameOutfitPromptModule = require(Prompts.RenameOutfitPrompt)
local UpdateOutfitPromptModule = require(Prompts.UpdateOutfitPrompt)
local LocalPlayer = game:GetService("Players").LocalPlayer
local Parent = script.Parent.Parent
local PromptTypeModule = require(Parent.PromptType)
local ScreenSizeUpdatedModule = require(Parent.Actions.ScreenSizeUpdated)
local Set = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true
}
local Map = {
	[PromptTypeModule.AllowInventoryReadAccess] = AllowInventoryReadAccessPromptModule,
	[PromptTypeModule.SaveAvatar] = SaveAvatarPromptModule,
	[PromptTypeModule.CreateOutfit] = CreateOutfitPromptModule,
	[PromptTypeModule.EnterOutfitName] = EnterOutfitNamePromptModule,
	[PromptTypeModule.SetFavorite] = SetFavoritePromptModule,
	[PromptTypeModule.DeleteOutfit] = DeleteOutfitPromptModule,
	[PromptTypeModule.RenameOutfit] = RenameOutfitPromptModule,
	[PromptTypeModule.UpdateOutfit] = UpdateOutfitPromptModule,
	[PromptTypeModule.SaveAvatarTimeout] = SaveAvatarTimeoutPromptModule
}
local AvatarEditorPromptsApp = RoactModule.PureComponent:extend("AvatarEditorPromptsApp")
AvatarEditorPromptsApp.validateProps = TModule.strictInterface({
	promptType = TModule.optional(TModule.userdata),
	screenSizeUpdated = TModule.callback
})

function AvatarEditorPromptsApp.init(p1)
	-- upvalues: Set (copy), UserInputService (copy), RoactGamepadModule (copy)
	p1:setState({
		isGamepad = Set[UserInputService:GetLastInputType()] or false
	})
	
	function p1.absoluteSizeChanged(Frame)
		-- upvalues: p1 (copy)
		p1.props.screenSizeUpdated(Frame.AbsoluteSize)
	end
	
	p1.focusController = RoactGamepadModule.createFocusController()
	p1.selectedCoreGuiObject = nil
	p1.selectedGuiObject = nil
end

function AvatarEditorPromptsApp.render(p1)
	-- upvalues: Map (copy), RoactModule (copy), ConnectionModule (copy), ExternalEventConnection (copy), UserInputService (copy), Set (copy), RoactGamepadModule (copy)
	local Element = nil
	
	if p1.props.promptType then
		local Entry = Map[p1.props.promptType]
		
		if Entry then
			Element = RoactModule.createElement(Entry)
		else
			error("Unexpected prompt type!")
		end
	end
	return if Element == nil then nil else RoactModule.createElement("ScreenGui", {
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		AutoLocalize = false,
		DisplayOrder = -1,
		[RoactModule.Change.AbsoluteSize] = p1.absoluteSizeChanged
	}, {
		Connection = RoactModule.createElement(ConnectionModule),
		LastInputTypeConnection = RoactModule.createElement(ExternalEventConnection, {
			event = UserInputService.LastInputTypeChanged,
			callback = function(p2)
				-- upvalues: p1 (copy), Set (upval)
				p1:setState({ isGamepad = Set[p2] or false })
			end
		}) or nil,
		PromptFrame = RoactModule.createElement(RoactGamepadModule.Focusable.Frame, {
			BackgroundTransparency = 1,
			focusController = p1.focusController,
			Size = UDim2.fromScale(1, 1)
		}, { Prompt = Element }) or nil
	})
end

function AvatarEditorPromptsApp.revertSelectedGuiObject(p1)
	-- upvalues: LocalPlayer (copy), CoreGui (copy), GuiService (copy)
	local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildWhichIsA("PlayerGui")
	
	if p1.selectedCoreGuiObject and p1.selectedCoreGuiObject:IsDescendantOf(CoreGui) then
		GuiService.SelectedCoreObject = p1.selectedCoreGuiObject
	elseif p1.selectedGuiObject and p1.selectedGuiObject:IsDescendantOf(PlayerGui) then
		GuiService.SelectedObject = p1.selectedGuiObject
		GuiService.SelectedCoreObject = nil
	else
		GuiService.SelectedCoreObject = nil
	end
	p1.selectedCoreGuiObject = nil
	p1.selectedGuiObject = nil
end

function AvatarEditorPromptsApp.didUpdate(p1, p2, p3)
	-- upvalues: GuiService (copy)
	local HasPromptType: boolean = p1.state.isGamepad and p1.props.promptType ~= nil
	
	if HasPromptType ~= (p3.isGamepad and p2.promptType ~= nil) then
		if HasPromptType then
			p1.selectedCoreGuiObject = GuiService.SelectedCoreObject
			p1.selectedGuiObject = GuiService.SelectedObject
			GuiService.SelectedObject = nil
			p1.focusController.captureFocus()
		else
			p1.focusController.releaseFocus()
			
			if p1.state.isGamepad then
				p1:revertSelectedGuiObject()
			end
		end
	end
end

function AvatarEditorPromptsApp.willUnmount(p1)
	if p1.state.isGamepad then
		p1:revertSelectedGuiObject()
	end
end

return RoactRoduxModule.connect(function(p1)
	return { promptType = p1.promptInfo.promptType }
end, function(Callback)
	-- upvalues: ScreenSizeUpdatedModule (copy)
	return {
		screenSizeUpdated = function(p1)
			-- upvalues: Callback (copy), ScreenSizeUpdatedModule (upval)
			return Callback(ScreenSizeUpdatedModule(p1))
		end
	}
end)(AvatarEditorPromptsApp)