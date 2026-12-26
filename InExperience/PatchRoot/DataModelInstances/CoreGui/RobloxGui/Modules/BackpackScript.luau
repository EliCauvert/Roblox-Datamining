-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 54.6ms ]]

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Modules = RobloxGui.Modules
local SignalsModule = require(CorePackages.Packages.Signals)
local InExperienceTopBarModule = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local InExperienceAppChatModalModule = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local FFlagMountCoreGuiBackpackModule = require(Modules.Flags.FFlagMountCoreGuiBackpack)
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local FFlagTopBarSignalizeSetCores = InExperienceTopBarModule.Flags.FFlagTopBarSignalizeSetCores
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ResponsiveModule = require(CorePackages.Workspace.Packages.Responsive)
local FFlagBackpackResponsiveUnits = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBackpackResponsiveUnits
local EnableHotbarHide = game:DefineFastFlag("EnableHotbarHide", false)
local FFlagStudioDeviceSimVRSwitchFixes = require(CorePackages.Workspace.Packages.SharedFlags).FFlagStudioDeviceSimVRSwitchFixes

local function featureSAToolEquipEnabled(): boolean --[[ Line: 35 | Recovered 2 calls inlined by the compiler ]]
	return workspace.AuthorityMode == Enum.AuthorityMode.Server
end

local Humanoid = {
	OpenClose = nil,
	IsHotbarVisible = false,
	IsOpen = false,
	StateChanged = Instance.new("BindableEvent"),
	ModuleName = "Backpack",
	KeepVRTopbarOpen = true,
	VRIsExclusive = true,
	VRClosesNonExclusive = true
}
local XOffset = 60
local Size14 = Enum.FontSize.Size14
local ScaledPreferredTransparency = 0.5 * UserGameSettings.PreferredTransparency
local _Color3 = Color3.new(0.12156862745098039, 0.12156862745098039, 0.12156862745098039)
local _Color3_1 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local _Color3_2 = Color3.new(0.35294117647058826, 0.5568627450980392, 0.9137254901960784)
local ScaledPreferredTransparency1 = 0.5 * UserGameSettings.PreferredTransparency
local _Color3_3 = Color3.new(1, 1, 1)
local _ = UDim2.new(0, 14, 0, 9)
local Value = Enum.KeyCode.Backquote.Value
local _Color3_4 = Color3.new(0, 0.6352941176470588, 1)
local InGameUnknownNamespaceBackpackSearch = "   Search"
local _Color3_5 = Color3.new(0.37, 0.37, 0.37)
local ScaledPreferredTransparency2 = 0.15 * UserGameSettings.PreferredTransparency
local Value1 = Enum.KeyCode.Zero.Value
local Value2 = Enum.KeyCode.Backspace.Value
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
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local VRService = game:GetService("VRService")
local GamepadService = game:GetService("GamepadService")
RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
local FFlagResponsiveUnitsDeprecateTenFoot = require(CorePackages.Workspace.Packages.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local NoFFlagResponsiveUnitsDeprecateTenFoot: boolean = require(RobloxGui.Modules.TenFootInterface):IsEnabled() and not FFlagResponsiveUnitsDeprecateTenFoot
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local GameTranslatorModule = require(Modules.GameTranslator)
pcall(function()
	-- upvalues: InGameUnknownNamespaceBackpackSearch (ref), RobloxTranslatorModule (copy)
	InGameUnknownNamespaceBackpackSearch = RobloxTranslatorModule:FormatByKey("InGame.UnknownNamespace.BACKPACK_SEARCH")
end)
local v1 = true

if NoFFlagResponsiveUnitsDeprecateTenFoot then
	XOffset = 100
	Size14 = Enum.FontSize.Size24
end
local Flag = false
local IsXBelow: boolean = if FFlagBackpackResponsiveUnits then ResponsiveModule.GetInputModeStore().getPreferredInputType() == ResponsiveModule.Input.Touch and GuiService:GetScreenResolution().X < 1024 else UserInputService.TouchEnabled and GuiService:GetScreenResolution().X < 1024
local LocalPlayer = Players.LocalPlayer
local Parent = nil
local Parent1 = nil
local Image = nil
local Frame = nil
local TextButton = nil
local ScrollFrame = nil
local Parent3 = nil
local ScrollUpButton = nil
local ScrollDownButton = nil
local Parent4 = nil
local Humanoid1 = nil
local Backpack = nil
local List = {}
local v2 = nil
local T = {}
local T1 = {}
local T2 = {}
local Count = 0
local HopperBin = nil
local Flag1 = false
local v3 = false
local Flag2 = false
local Flag3 = false
local List1 = {}
local List2 = {}
local Flag4 = false
local CurrentTime = 0
local NumberOfHotbarSlots: number = if IsXBelow then 3 else 10
local A: number = if IsXBelow then 2 else 4
local v4 = nil
Humanoid.BackpackEmpty = CreateFunction("BindableEvent")({ Name = "BackpackEmpty" })
Humanoid.BackpackItemAdded = CreateFunction("BindableEvent")({ Name = "BackpackAdded" })
Humanoid.BackpackItemRemoved = CreateFunction("BindableEvent")({ Name = "BackpackRemoved" })

local function NewGui(Str, Name)
	-- upvalues: Size14 (ref)
	local NewInstance = Instance.new(Str)
	NewInstance.Name = Name
	NewInstance.BackgroundColor3 = Color3.new(0, 0, 0)
	NewInstance.BackgroundTransparency = 1
	NewInstance.BorderColor3 = Color3.new(0, 0, 0)
	NewInstance.BorderSizePixel = 0
	NewInstance.Size = UDim2.new(1, 0, 1, 0)
	
	if Str:match("Text") then
		NewInstance.TextColor3 = Color3.new(1, 1, 1)
		NewInstance.Text = ""
		NewInstance.Font = Enum.Font.SourceSans
		NewInstance.FontSize = Size14
		NewInstance.TextWrapped = true
		
		if Str == "TextButton" then
			NewInstance.Font = Enum.Font.SourceSansBold
			NewInstance.BorderSizePixel = 1
		end
	end
	return NewInstance
end

local function FindLowestEmpty()
	-- upvalues: NumberOfHotbarSlots (ref), List (copy)
	local Item = nil
	for i = 1, NumberOfHotbarSlots do
		Item = List[i]
		
		if not Item.Tool then
			return Item
		end
	end
	return nil
end

function Humanoid.IsInventoryEmpty(): boolean
	-- upvalues: NumberOfHotbarSlots (ref), List (copy)
	for i = NumberOfHotbarSlots + 1, #List do
		local Item = List[i]
		
		if Item and Item.Tool then
			return false
		end
	end
	return true
end

local function UseGazeSelection(): boolean
	return false
end

local function AdjustHotbarFrames(p1)
	-- upvalues: Frame (ref), NumberOfHotbarSlots (ref), Count (ref), EnableHotbarHide (copy), List (copy), Image (ref), Humanoid (copy)
	local Visible = Frame.Visible
	local NumberOfHotbarSlots1 = Visible and NumberOfHotbarSlots or Count
	local Count1 = 0
	local NoP2: boolean = if EnableHotbarHide then NumberOfHotbarSlots1 >= 1 and not p1 else NumberOfHotbarSlots1 >= 1
	for i = 1, NumberOfHotbarSlots do
		local Item = List[i]
		
		if (if EnableHotbarHide then Item.Tool and not p1 else Item.Tool) or Visible then
			Count1 += 1
			Item:Readjust(Count1, NumberOfHotbarSlots1)
			Item.Frame.Visible = true
		else
			Item.Frame.Visible = false
		end
	end
	local Image1 = Image
	local NoVisible = not Visible
	
	if NoVisible then
		NoVisible = NoP2
		
		if not NoVisible then
			local Flag = true
			
			for i = NumberOfHotbarSlots + 1, #List do
				local Item = List[i]
				
				if not Item or not Item.Tool then
					continue
				end
				Flag = false
				break
			end
			NoVisible = not Flag
		end
	end
	Image1.Visible = NoVisible
	Image.Position = UDim2.new(0.5, -15, 1, if NoP2 then -110 else -50)
	Humanoid.IsHotbarVisible = NoP2
end

local function UpdateScrollingFrameCanvasSize()
	-- upvalues: ScrollFrame (ref), XOffset (ref), Parent3 (ref)
	ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, math.ceil((#Parent3:GetChildren() - 1) / math.floor(ScrollFrame.AbsoluteSize.X / (XOffset + 5))) * (XOffset + 5) + 5)
end

local function AdjustInventoryFrames()
	-- upvalues: NumberOfHotbarSlots (ref), List (copy), UpdateScrollingFrameCanvasSize (copy)
	for i = NumberOfHotbarSlots + 1, #List do
		local Item = List[i]
		Item.Frame.LayoutOrder = Item.Index
		Item.Frame.Visible = Item.Tool ~= nil
	end
	UpdateScrollingFrameCanvasSize()
end

local function UpdateBackpackLayout()
	-- upvalues: Parent1 (ref), NumberOfHotbarSlots (ref), XOffset (ref), Frame (ref), A (copy), ScrollFrame (ref), AdjustHotbarFrames (copy), AdjustInventoryFrames (copy)
	Parent1.Size = UDim2.new(0, 5 + NumberOfHotbarSlots * (XOffset + 5), 0, XOffset + 5 + 5)
	Parent1.Position = UDim2.new(0.5, -Parent1.Size.X.Offset / 2, 1, -Parent1.Size.Y.Offset)
	Frame.Size = UDim2.new(0, Parent1.Size.X.Offset, 0, Parent1.Size.Y.Offset * A + 40)
	Frame.Position = UDim2.new(0.5, -Frame.Size.X.Offset / 2, 1, Parent1.Position.Y.Offset - Frame.Size.Y.Offset)
	ScrollFrame.Size = UDim2.new(1, ScrollFrame.ScrollBarThickness + 1, 1, -40)
	ScrollFrame.Position = UDim2.new(0, 0, 0, 40)
	AdjustHotbarFrames()
	AdjustInventoryFrames()
end

local function Clamp(A: number, OffsetDelta: number, YDelta: number): number --[[ Line: 302 | Recovered 2 calls inlined by the compiler ]]
	return (math.min(OffsetDelta, (math.max(A, YDelta))))
end

local function CheckBounds(Frame: Frame, p2, p3): boolean
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	
	return AbsolutePosition.X < p2 and (p2 <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y < p3) and p3 <= AbsolutePosition.Y + AbsoluteSize.Y
end

local function GetOffset(Frame: Frame, Vector) --[[ Line: 312 | Recovered 1 call inlined by the compiler ]]
	return (Frame.AbsolutePosition + Frame.AbsoluteSize / 2 - Vector).magnitude
end

local function DisableActiveHopper()
	-- upvalues: HopperBin (ref), T (copy)
	HopperBin:ToggleSelect()
	T[HopperBin]:UpdateEquipView()
	HopperBin = nil
end

local function UnequipAllTools() --[[ Line: 323 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: Humanoid1 (ref), HopperBin (ref), T (copy)
	if Humanoid1 then
		Humanoid1:UnequipTools()
		
		if HopperBin then
			HopperBin:ToggleSelect()
			T[HopperBin]:UpdateEquipView()
			HopperBin = nil
		end
	end
end

local function EquipNewTool(HopperBin1)
	-- upvalues: Humanoid1 (ref), HopperBin (ref), T (copy), LocalPlayer (ref), Parent4 (ref), UnequipAllTools (copy), featureSAToolEquipEnabled (copy)
	UnequipAllTools()
	if HopperBin1:IsA("HopperBin") then
		HopperBin1:ToggleSelect()
		T[HopperBin1]:UpdateEquipView()
		HopperBin = HopperBin1
		
		return
	end
	if featureSAToolEquipEnabled() then
		LocalPlayer:RequestTool(HopperBin1)
	end
	HopperBin1.Parent = Parent4
end

local function IsEquipped(Tool) --[[ Line: 348 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: Parent4 (ref)
	return Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == Parent4)
end

local function MakeSlot(Parent, p2)
	-- upvalues: List (copy), ScaledPreferredTransparency1 (ref), _Color3_1 (copy), _Color3 (copy), Parent1 (ref), XOffset (ref), GameTranslatorModule (copy), NumberOfHotbarSlots (ref), Frame (ref), Count (ref), v3 (ref), Flag (ref), ContextActionService (copy), T (copy), v2 (ref), Parent4 (ref), v4 (ref), NewGui (copy), _Color3_2 (copy), T2 (copy), UpdateScrollingFrameCanvasSize (copy), LocalPlayer (ref), Humanoid1 (ref), HopperBin (ref), Backpack (ref), EquipNewTool (copy), _Color3_3 (copy), MakeSlot (copy), Parent3 (ref), Flag3 (ref), T1 (copy), Value1 (copy), ScrollFrame (ref), IsEquipped (copy), featureSAToolEquipEnabled (copy), GetOffset (copy)
	local p3 = p2 or #List + 1
	local Frame1 = nil
	local Frame2 = nil
	local ImageLabel = nil
	local TextLabel = nil
	local ChangedConnection = nil
	local Frame3 = nil
	local Label = nil
	local TextLabel1 = nil
	
	local function UpdateSlotFading() --[[ Line: 377 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Frame1 (ref), ScaledPreferredTransparency1 (upval), _Color3_1 (upval), _Color3 (upval)
		Frame1.SelectionImageObject = nil
		Frame1.BackgroundTransparency = if Frame1.Draggable then 0 else ScaledPreferredTransparency1
		Frame1.BackgroundColor3 = Frame1.Draggable and _Color3_1 or _Color3
	end
	
	local Data = {
		Tool = nil,
		Index = p3,
		Frame = nil,
		Readjust = function(_, Count, A: number)
			-- upvalues: Parent1 (upval), XOffset (upval), Frame1 (ref)
			Frame1.Position = UDim2.new(0, Parent1.Size.X.Offset / 2 - XOffset / 2 + (XOffset + 5) * (Count - (A / 2 + 0.5)), 0, 5)
		end,
		Fill = function(p4, Tool: Tool)
			-- upvalues: ImageLabel (ref), TextLabel (ref), GameTranslatorModule (upval), Label (ref), ChangedConnection (ref), NumberOfHotbarSlots (upval), Frame (upval), Frame1 (ref), Count (upval), v3 (upval), Flag (upval), ContextActionService (upval), T (upval), v2 (upval), List (upval)
			if not Tool then
				return p4:Clear()
			end
			p4.Tool = Tool
			
			local function assignToolData()
				-- upvalues: Tool (copy), ImageLabel (upval), TextLabel (upval), GameTranslatorModule (upval), Label (upval)
				local TextureId = Tool.TextureId
				ImageLabel.Image = TextureId
				
				if TextureId == "" then
					TextLabel.Visible = true
				else
					TextLabel.Visible = false
				end
				GameTranslatorModule:TranslateAndRegister(TextLabel, Tool, Tool.Name)
				
				if Label and Tool:IsA("Tool") then
					GameTranslatorModule:TranslateAndRegister(Label, Tool, Tool.ToolTip)
					local NewX = Label.TextBounds.X + 6
					Label.Size = UDim2.new(0, NewX, 0, 16)
					Label.Position = UDim2.new(0.5, -NewX / 2, 0, -25)
				end
			end
			
			assignToolData()
			
			if ChangedConnection then
				ChangedConnection:disconnect()
				ChangedConnection = nil
			end
			ChangedConnection = Tool.Changed:connect(function(p5)
				-- upvalues: assignToolData (copy)
				if p5 == "TextureId" or p5 == "Name" or p5 == "ToolTip" then
					assignToolData()
				end
			end)
			local IsIndexBelow = p4.Index <= NumberOfHotbarSlots
			local Visible = Frame.Visible
			
			if not IsIndexBelow or Visible then
				Frame1.Draggable = true
			end
			p4:UpdateEquipView()
			
			if IsIndexBelow then
				Count += 1
				
				if v3 and Count >= 1 and not Flag then
					Flag = true
					ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
				end
			end
			T[Tool] = p4
			local v5 = nil
			local Item = nil
			
			for i = 1, NumberOfHotbarSlots do
				Item = List[i]
				
				if Item.Tool then
					continue
				end
				v5 = Item
				break
			end
			v2 = v5
		end,
		Clear = function(p5)
			-- upvalues: ChangedConnection (ref), ImageLabel (ref), TextLabel (ref), Label (ref), Frame1 (ref), NumberOfHotbarSlots (upval), Count (upval), Flag (upval), ContextActionService (upval), T (upval), v2 (upval), List (upval)
			if not p5.Tool then return end
			if ChangedConnection then
				ChangedConnection:disconnect()
				ChangedConnection = nil
			end
			ImageLabel.Image = ""
			TextLabel.Text = ""
			
			if Label then
				Label.Text = ""
				Label.Visible = false
			end
			Frame1.Draggable = false
			p5:UpdateEquipView(true)
			
			if p5.Index <= NumberOfHotbarSlots then
				Count -= 1
				
				if Count < 1 then
					Flag = false
					ContextActionService:UnbindAction("RBXHotbarEquip")
				end
			end
			T[p5.Tool] = nil
			p5.Tool = nil
			local v6 = nil
			local Item = nil
			
			for i = 1, NumberOfHotbarSlots do
				Item = List[i]
				
				if Item.Tool then
					continue
				end
				v6 = Item
				break
			end
			v2 = v6
		end
	}
	
	function Data.UpdateEquipView(p6, p7)
		-- upvalues: Parent4 (upval), v4 (upval), Data (copy), Frame3 (ref), NewGui (upval), Frame1 (ref), _Color3_2 (upval), ScaledPreferredTransparency1 (upval), _Color3_1 (upval), _Color3 (upval), UpdateSlotFading (copy), IsEquipped (upval)
		local Flag = false
		
		if p7 then
			Flag = true
		else
			local Tool = p6.Tool
			
			if IsEquipped(Tool) then
				v4 = Data
				
				if not Frame3 then
					Frame3 = NewGui("Frame", "Equipped")
					Frame3.ZIndex = Frame1.ZIndex
					
					for _, Value in pairs({
						{ 0.1, 1, 0, 0 },
						{ 0.8, 0.1, 0.1, 0 },
						{ 0.1, 1, 0.9, 0 },
						{ 0.8, 0.1, 0.1, 0.9 }
					}) do
						local Frame = NewGui("Frame", "Edge")
						Frame.BackgroundTransparency = 0
						Frame.BackgroundColor3 = _Color3_2
						Frame.Size = UDim2.new(Value[1], 0, Value[2], 0)
						Frame.Position = UDim2.new(Value[3], 0, Value[4], 0)
						Frame.ZIndex = Frame3.ZIndex
						Frame.Parent = Frame3
					end
				end
				Frame3.Parent = Frame1
			else
				Flag = true
			end
		end
		if Flag then
			if Frame3 then
				Frame3.Parent = nil
			end
		end
		UpdateSlotFading()
	end
	
	function Data.IsEquipped(p8)
		-- upvalues: Parent4 (upval), IsEquipped (upval)
		local Tool = p8.Tool
		
		return IsEquipped(Tool)
	end
	
	function Data.Delete(p8)
		-- upvalues: T2 (upval), Frame1 (ref), List (upval), UpdateScrollingFrameCanvasSize (upval)
		T2[Frame1] = nil
		Frame1:Destroy()
		table.remove(List, p8.Index)
		
		for i = p8.Index, #List do
			List[i]:SlideBack()
		end
		UpdateScrollingFrameCanvasSize()
	end
	
	function Data.Swap(p9, GamepadSwapSlot)
		local Tool = p9.Tool
		local Tool1 = GamepadSwapSlot.Tool
		p9:Clear()
		
		if Tool1 then
			GamepadSwapSlot:Clear()
			p9:Fill(Tool1)
		end
		if Tool then
			GamepadSwapSlot:Fill(Tool)
		else
			GamepadSwapSlot:Clear()
		end
	end
	
	function Data.SlideBack(p9)
		-- upvalues: Frame1 (ref)
		p9.Index -= 1
		Frame1.Name = p9.Index
		Frame1.LayoutOrder = p9.Index
	end
	
	function Data:TurnNumber(Visible)
		-- upvalues: TextLabel1 (ref)
		if TextLabel1 then
			TextLabel1.Visible = Visible
		end
	end
	
	function Data.SetClickability(p9, p10)
		-- upvalues: Frame1 (ref), ScaledPreferredTransparency1 (upval), _Color3_1 (upval), _Color3 (upval), UpdateSlotFading (copy)
		if p9.Tool then
			Frame1.Draggable = not p10
			UpdateSlotFading()
		end
	end
	
	function Data.CheckTerms(p9, List): number
		-- upvalues: TextLabel (ref), Label (ref)
		local Total = 0
		
		local function checkEm(Text: string, p10)
			-- upvalues: Total (ref)
			local _, Replaced2 = Text:lower():gsub(p10, "")
			Total += Replaced2
		end
		
		local Tool = p9.Tool
		
		if Tool then
			for i in pairs(List) do
				local _, Replaced2 = TextLabel.Text:lower():gsub(i, "")
				Total += Replaced2
				
				if Tool:IsA("Tool") then
					local _, Replaced2_1 = (Label and Label.Text or ""):lower():gsub(i, "")
					Total += Replaced2_1
				end
			end
		end
		return Total
	end
	
	function Data:Select(p10)
		-- upvalues: Data (copy), Parent4 (upval), LocalPlayer (upval), Humanoid1 (upval), HopperBin (upval), T (upval), Backpack (upval), EquipNewTool (upval), IsEquipped (upval), featureSAToolEquipEnabled (upval)
		if p10 then return end
		local Tool = Data.Tool
		
		if Tool then
			if IsEquipped(Tool) then
				if featureSAToolEquipEnabled() and not Tool:IsA("HopperBin") then
					LocalPlayer:RequestTool(nil)
				end
				if Humanoid1 then
					Humanoid1:UnequipTools()
					
					if HopperBin then
						HopperBin:ToggleSelect()
						T[HopperBin]:UpdateEquipView()
						HopperBin = nil
					end
				end
			elseif Tool.Parent == Backpack then
				EquipNewTool(Tool)
			end
		end
	end
	
	Frame1 = NewGui("TextButton", p3)
	Frame1.BackgroundColor3 = _Color3
	Frame1.BorderColor3 = _Color3_3
	Frame1.Text = ""
	Frame1.AutoButtonColor = false
	Frame1.BorderSizePixel = 0
	Frame1.Size = UDim2.new(0, XOffset, 0, XOffset)
	Frame1.Active = true
	Frame1.Draggable = false
	Frame1.BackgroundTransparency = ScaledPreferredTransparency1
	Frame1.MouseButton1Click:connect(function()
		-- upvalues: Data (copy)
		changeSlot(Data)
	end)
	Data.Frame = Frame1
	local Frame4 = NewGui("Frame", "SelectionObjectClipper")
	Frame4.Visible = false
	Frame4.Parent = Frame1
	local ImageLabel1 = NewGui("ImageLabel", "Selector")
	ImageLabel1.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel1.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
	ImageLabel1.ScaleType = Enum.ScaleType.Slice
	ImageLabel1.SliceCenter = Rect.new(12, 12, 52, 52)
	ImageLabel1.Parent = Frame4
	ImageLabel = NewGui("ImageLabel", "Icon")
	ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
	ImageLabel.Position = UDim2.new(0.1, 0, 0.1, 0)
	ImageLabel.Parent = Frame1
	TextLabel = NewGui("TextLabel", "ToolName")
	TextLabel.Size = UDim2.new(1, -2, 1, -2)
	TextLabel.Position = UDim2.new(0, 1, 0, 1)
	TextLabel.Parent = Frame1
	Data.Frame.LayoutOrder = Data.Index
	
	if p3 <= NumberOfHotbarSlots then
		Label = NewGui("TextLabel", "ToolTip")
		Label.TextWrapped = false
		Label.TextYAlignment = Enum.TextYAlignment.Top
		Label.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
		Label.BackgroundTransparency = 0
		Label.Visible = false
		Label.Parent = Frame1
		Frame1.MouseEnter:connect(function()
			-- upvalues: Label (ref)
			if Label.Text ~= "" then
				Label.Visible = true
			end
		end)
		Frame1.MouseLeave:connect(function()
			-- upvalues: Label (ref)
			Label.Visible = false
		end)
		
		function Data.MoveToInventory(p10)
			-- upvalues: Data (copy), NumberOfHotbarSlots (upval), MakeSlot (upval), Parent3 (upval), Parent4 (upval), Humanoid1 (upval), HopperBin (upval), T (upval), Flag3 (upval), Frame (upval), IsEquipped (upval)
			if Data.Index <= NumberOfHotbarSlots then
				local Tool = Data.Tool
				p10:Clear()
				local Slot = MakeSlot(Parent3)
				Slot:Fill(Tool)
				
				if IsEquipped(Tool) and Humanoid1 then
					Humanoid1:UnequipTools()
					
					if HopperBin then
						HopperBin:ToggleSelect()
						T[HopperBin]:UpdateEquipView()
						HopperBin = nil
					end
				end
				if Flag3 then
					Slot.Frame.Visible = false
					Slot.Parent = Frame
				end
			end
		end
		
		if p3 < 10 or p3 == NumberOfHotbarSlots then
			local P14_1: number = p3 < 10 and p3 or 0
			TextLabel1 = NewGui("TextLabel", "Number")
			TextLabel1.Text = P14_1
			TextLabel1.Size = UDim2.new(0.15, 0, 0.15, 0)
			TextLabel1.Visible = false
			TextLabel1.Parent = Frame1
			
			T1[Value1 + P14_1] = function(p10)
				-- upvalues: Data (copy)
				Data:Select(p10)
			end
		end
	end
	local Position = Frame1.Position
	local A = 0
	local Parent2 = nil
	Frame1.DragBegin:connect(function(InitialPosition)
		-- upvalues: T2 (upval), Frame1 (ref), Position (ref), ImageLabel (ref), TextLabel (ref), TextLabel1 (ref), Frame3 (ref), Parent2 (ref), Parent3 (upval), Frame (upval), Frame2 (ref), NewGui (upval)
		T2[Frame1] = true
		Position = InitialPosition
		Frame1.BorderSizePixel = 2
		Frame1.ZIndex = 2
		ImageLabel.ZIndex = 2
		TextLabel.ZIndex = 2
		Frame1.Parent.ZIndex = 2
		
		if TextLabel1 then
			TextLabel1.ZIndex = 2
		end
		if Frame3 then
			Frame3.ZIndex = 2
			
			for _, Child in pairs(Frame3:GetChildren()) do
				Child.ZIndex = 2
			end
		end
		Parent2 = Frame1.Parent
		
		if Parent2 == Parent3 then
			local _ = Frame1.AbsolutePosition
			local _UDim2 = UDim2.new(0, Frame1.AbsolutePosition.X - Frame.AbsolutePosition.X, 0, Frame1.AbsolutePosition.Y - Frame.AbsolutePosition.Y)
			Frame1.Parent = Frame
			Frame1.Position = _UDim2
			Frame2 = NewGui("Frame", "FakeSlot")
			Frame2.LayoutOrder = Frame1.LayoutOrder
			Frame2.Size = Frame1.Size
			Frame2.BackgroundTransparency = 1
			Frame2.Parent = Parent3
		end
	end)
	Frame1.DragStopped:connect(function(X, Y)
		-- upvalues: Frame2 (ref), Frame1 (ref), Position (ref), Parent2 (ref), ImageLabel (ref), TextLabel (ref), TextLabel1 (ref), Frame3 (ref), T2 (upval), Data (copy), Frame (upval), NumberOfHotbarSlots (upval), A (ref), v2 (upval), Parent1 (upval), List (upval), Parent4 (upval), Humanoid1 (upval), HopperBin (upval), T (upval), Flag3 (upval), GetOffset (upval), IsEquipped (upval)
		if Frame2 then
			Frame2:Destroy()
		end
		local CurrentTime = tick()
		Frame1.Position = Position
		Frame1.Parent = Parent2
		Frame1.BorderSizePixel = 0
		Frame1.ZIndex = 1
		ImageLabel.ZIndex = 1
		TextLabel.ZIndex = 1
		Parent2.ZIndex = 1
		
		if TextLabel1 then
			TextLabel1.ZIndex = 1
		end
		if Frame3 then
			Frame3.ZIndex = 1
			
			for _, Child in pairs(Frame3:GetChildren()) do
				Child.ZIndex = 1
			end
		end
		T2[Frame1] = nil
		
		if not Data.Tool then return end
		local Frame4 = Frame
		local AbsolutePosition = Frame4.AbsolutePosition
		local AbsoluteSize = Frame4.AbsoluteSize
		
		if AbsolutePosition.X < X and (X <= AbsolutePosition.X + AbsoluteSize.X and (AbsolutePosition.Y < Y and Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
			if Data.Index <= NumberOfHotbarSlots then
				Data:MoveToInventory()
			end
			if NumberOfHotbarSlots < Data.Index and CurrentTime - A < 0.5 then
				if v2 then
					local Tool = Data.Tool
					Data:Clear()
					v2:Fill(Tool)
					Data:Delete()
				end
				CurrentTime = 0
			end
		else
			local Frame5 = Parent1
			local AbsolutePosition1 = Frame5.AbsolutePosition
			local AbsoluteSize1 = Frame5.AbsoluteSize
			
			if AbsolutePosition1.X < X and (X <= AbsolutePosition1.X + AbsoluteSize1.X and (AbsolutePosition1.Y < Y and Y <= AbsolutePosition1.Y + AbsoluteSize1.Y)) then
				local List1 = { math.huge, nil }
				
				for i = 1, NumberOfHotbarSlots do
					local Item = List[i]
					local Frame6 = Item.Frame
					local Offset = GetOffset(Frame6, Vector2.new(X, Y))
					
					if Offset < List1[1] then
						List1 = { Offset, Item }
					end
				end
				local Item1 = List1[2]
				
				if Item1 ~= Data then
					Data:Swap(Item1)
					
					if NumberOfHotbarSlots < Data.Index then
						local Tool = Data.Tool
						
						if Tool then
							if IsEquipped(Tool) and Humanoid1 then
								Humanoid1:UnequipTools()
								
								if HopperBin then
									HopperBin:ToggleSelect()
									T[HopperBin]:UpdateEquipView()
									HopperBin = nil
								end
							end
							if Flag3 then
								Data.Frame.Visible = false
								Data.Frame.Parent = Frame
							end
						else
							Data:Delete()
						end
					end
				end
			elseif Data.Index <= NumberOfHotbarSlots then
				Data:MoveToInventory()
			end
		end
		A = CurrentTime
	end)
	Frame1.Parent = Parent
	List[p3] = Data
	
	if NumberOfHotbarSlots < p3 then
		UpdateScrollingFrameCanvasSize()
		
		if Frame.Visible and not Flag3 then
			ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollFrame.CanvasSize.Y.Offset - ScrollFrame.AbsoluteSize.Y)))
		end
	end
	return Data
end

local function SetNumberOfHotbarSlots(Value: number)
	-- upvalues: NumberOfHotbarSlots (ref), List (copy), MakeSlot (copy), Parent1 (ref), v2 (ref), Count (ref), UpdateBackpackLayout (copy)
	if NumberOfHotbarSlots ~= Value then
		local NumberOfHotbarSlots1: number = NumberOfHotbarSlots
		
		if Value < NumberOfHotbarSlots1 then
			for i = NumberOfHotbarSlots1, Value + 1, -1 do
				local Item = List[i]
				
				if Item then
					Item:MoveToInventory()
					Item:Delete()
				end
			end
			for i2 = NumberOfHotbarSlots1, Value + 1, -1 do
				local Item = List[i2]
				
				if not Item.Tool then
					Item:Delete()
				end
			end
		else
			for i1 = NumberOfHotbarSlots1, Value do
				NumberOfHotbarSlots = i1
				
				if List[i1] then
					local _ = List[i1]
					local Tool = List[i1].Tool
					local Slot = MakeSlot(Parent1, i1)
					
					if Tool then
						Slot:Fill(Tool)
					elseif not v2 then
						v2 = Slot
					end
				else
					local Slot1 = MakeSlot(Parent1, i1)
					Slot1.Frame.Visible = false
					
					if not v2 then
						v2 = Slot1
					end
				end
			end
		end
		NumberOfHotbarSlots = Value
		Count = 0
		
		for i = 1, NumberOfHotbarSlots do
			if List[i] and List[i].Tool then
				Count += 1
			end
		end
		UpdateBackpackLayout()
	end
end

local function OnChildAdded(Child: Tool)
	-- upvalues: Parent4 (ref), Humanoid1 (ref), CurrentTime (ref), HopperBin (ref), T (copy), Flag1 (ref), LocalPlayer (ref), v2 (ref), MakeSlot (copy), Parent3 (ref), List (copy), Backpack (ref), AdjustHotbarFrames (copy), NumberOfHotbarSlots (ref), Frame (ref), Humanoid (copy), UnequipAllTools (copy)
	if Child:IsA("Tool") or Child:IsA("HopperBin") then
		if Child.Parent == Parent4 then
			CurrentTime = tick()
		end
		if HopperBin and Child.Parent == Parent4 then
			HopperBin:ToggleSelect()
			T[HopperBin]:UpdateEquipView()
			HopperBin = nil
		end
		if not Flag1 and Child.Parent == Parent4 and not T[Child] then
			local StarterGear = LocalPlayer:FindFirstChild("StarterGear")
			
			if StarterGear and StarterGear:FindFirstChild(Child.Name) then
				Flag1 = true
				local v7 = v2 or MakeSlot(Parent3)
				for i = v7.Index, 1, -1 do
					local Item = List[i]
					local IDelta = i - 1
					
					if IDelta > 0 then
						List[IDelta]:Swap(Item)
					else
						Item:Fill(Child)
					end
				end
				for _, Tool in pairs(Parent4:GetChildren()) do
					if Tool:IsA("Tool") and Tool ~= Child then
						Tool.Parent = Backpack
					end
				end
				AdjustHotbarFrames()
				
				return
			end
		end
		local Entry = T[Child]
		
		if Entry then
			Entry:UpdateEquipView()
		else
			local v8 = v2 or MakeSlot(Parent3)
			v8:Fill(Child)
			
			if v8.Index <= NumberOfHotbarSlots and not Frame.Visible then
				AdjustHotbarFrames()
			end
			if Child:IsA("HopperBin") and Child.Active then
				UnequipAllTools()
				HopperBin = Child
			end
		end
		Humanoid.BackpackItemAdded:Fire()
	elseif Child:IsA("Humanoid") and Child.Parent == Parent4 then
		Humanoid1 = Child
	end
end

local function OnChildRemoved(Child)
	-- upvalues: CurrentTime (ref), Parent4 (ref), Backpack (ref), T (copy), NumberOfHotbarSlots (ref), Frame (ref), AdjustHotbarFrames (copy), HopperBin (ref), Humanoid (copy), List (copy)
	if not Child:IsA("Tool") and not Child:IsA("HopperBin") then return end
	CurrentTime = tick()
	local Parent = Child.Parent
	
	if Parent == Parent4 or Parent == Backpack then return end
	local Entry = T[Child]
	
	if Entry then
		Entry:Clear()
		
		if NumberOfHotbarSlots < Entry.Index then
			Entry:Delete()
		elseif not Frame.Visible then
			AdjustHotbarFrames()
		end
	end
	if Child == HopperBin then
		HopperBin = nil
	end
	Humanoid.BackpackItemRemoved:Fire()
	local Flag = true
	
	for i = NumberOfHotbarSlots + 1, #List do
		local Item = List[i]
		
		if not Item or not Item.Tool then
			continue
		end
		Flag = false
		break
	end
	if Flag then
		Humanoid.BackpackEmpty:Fire()
	end
end

local function OnCharacterAdded(Character)
	-- upvalues: List (copy), NumberOfHotbarSlots (ref), HopperBin (ref), List2 (ref), Parent4 (ref), OnChildRemoved (copy), OnChildAdded (copy), Backpack (ref), LocalPlayer (ref), AdjustHotbarFrames (copy)
	for i = #List, 1, -1 do
		local Item = List[i]
		
		if Item.Tool then
			Item:Clear()
		end
		if NumberOfHotbarSlots < i then
			Item:Delete()
		end
	end
	HopperBin = nil
	
	for _, Value in pairs(List2) do
		Value:disconnect()
	end
	List2 = {}
	Parent4 = Character
	table.insert(List2, Character.ChildRemoved:connect(OnChildRemoved))
	table.insert(List2, Character.ChildAdded:connect(OnChildAdded))
	
	for _, Child in pairs(Character:GetChildren()) do
		OnChildAdded(Child)
	end
	Backpack = LocalPlayer:WaitForChild("Backpack")
	table.insert(List2, Backpack.ChildRemoved:connect(OnChildRemoved))
	table.insert(List2, Backpack.ChildAdded:connect(OnChildAdded))
	
	for _, Child1 in pairs(Backpack:GetChildren()) do
		OnChildAdded(Child1)
	end
	AdjustHotbarFrames()
end

local function OnInputBegan(Input, GameProcessed)
	-- upvalues: Flag2 (ref), v3 (ref), Value2 (copy), T1 (copy), Frame (ref), Humanoid (copy)
	if Input.UserInputType == Enum.UserInputType.Keyboard and not Flag2 and (v3 or Input.KeyCode.Value == Value2) then
		local Entry: (any) -> () = T1[Input.KeyCode.Value]
		
		if Entry then
			Entry(GameProcessed)
		end
	end
	local UserInputType = Input.UserInputType
	
	if not GameProcessed and (UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch) and Frame.Visible then
		Humanoid.OpenClose()
	end
end

local function OnUISChanged(Property)
	-- upvalues: UserInputService (copy), VRService (copy), NumberOfHotbarSlots (ref), List (copy)
	if Property == "KeyboardEnabled" or Property == "VREnabled" then
		local NoVREnabled: boolean = UserInputService.KeyboardEnabled and not VRService.VREnabled
		for i = 1, NumberOfHotbarSlots do
			List[i]:TurnNumber(NoVREnabled)
		end
	end
end

local Input = nil
local CurrentTime1 = nil

local function v102() end

local _Vector2 = Vector2.new(0, 0)

function unbindAllGamepadEquipActions()
	-- upvalues: ContextActionService (copy)
	ContextActionService:UnbindAction("RBXBackpackHasGamepadFocus")
	ContextActionService:UnbindAction("RBXCloseInventory")
end

local function setHotbarVisibility(Visible, p10)
	-- upvalues: NumberOfHotbarSlots (ref), List (copy)
	for i = 1, NumberOfHotbarSlots do
		local Item = List[i]
		
		if Item and Item.Frame and (p10 or Item.Tool) then
			Item.Frame.Visible = Visible
		end
	end
end

local function getInputDirection(Input): Vector2
	-- upvalues: _Vector2 (ref)
	local A: number = if Input.UserInputState == Enum.UserInputState.End then -1 else 1
	
	if Input.KeyCode == Enum.KeyCode.Thumbstick1 then
		local Magnitude: number = Input.Position.magnitude
		_Vector2 = if Magnitude > 0.98 then Vector2.new(Input.Position.x / Magnitude, -Input.Position.y / Magnitude) else Vector2.new(0, 0)
	elseif Input.KeyCode == Enum.KeyCode.DPadLeft then
		_Vector2 = Vector2.new(_Vector2.x - A * 1, _Vector2.y)
	elseif Input.KeyCode == Enum.KeyCode.DPadRight then
		_Vector2 = Vector2.new(_Vector2.x + A * 1, _Vector2.y)
	elseif Input.KeyCode == Enum.KeyCode.DPadUp then
		_Vector2 = Vector2.new(_Vector2.x, _Vector2.y - A * 1)
	elseif Input.KeyCode == Enum.KeyCode.DPadDown then
		_Vector2 = Vector2.new(_Vector2.x, _Vector2.y + A * 1)
	else
		_Vector2 = Vector2.new(0, 0)
	end
	return _Vector2
end

local function _(_, _, Input)
	-- upvalues: getInputDirection (copy), NumberOfHotbarSlots (ref), List (copy), Humanoid1 (ref), HopperBin (ref), T (copy), UnequipAllTools (copy)
	local InputDirection = getInputDirection(Input)
	
	if InputDirection == Vector2.new(0, 0) then return end
	local AngleDelta = math.atan2(InputDirection.y, InputDirection.x) - -(math.pi / 2)
	
	if AngleDelta < 0 then
		AngleDelta += math.tau
	end
	local FlooredAngleDelta = math.floor(AngleDelta / math.pi / 4 + 1 + 0.5)
	
	if NumberOfHotbarSlots < FlooredAngleDelta then
		FlooredAngleDelta = 1
	end
	if FlooredAngleDelta > 0 then
		local Item = List[FlooredAngleDelta]
		
		if Item and Item.Tool and not Item:IsEquipped() then
			Item:Select()
		end
	else
		UnequipAllTools()
	end
end

function changeToolFunc(_, UserInputState, Input1)
	-- upvalues: Input (ref), CurrentTime1 (ref), Humanoid1 (ref), HopperBin (ref), T (copy), NumberOfHotbarSlots (ref), List (copy), v4 (ref), UnequipAllTools (copy)
	if UserInputState ~= Enum.UserInputState.Begin then return end
	if Input and (Input.KeyCode == Enum.KeyCode.ButtonR1 and Input1.KeyCode == Enum.KeyCode.ButtonL1 or Input.KeyCode == Enum.KeyCode.ButtonL1 and Input1.KeyCode == Enum.KeyCode.ButtonR1) and tick() - CurrentTime1 <= 0.06 then
		UnequipAllTools()
		Input = Input1
		CurrentTime1 = tick()
	else
		Input = Input1
		CurrentTime1 = tick()
		delay(0.06, function()
			-- upvalues: Input (upval), Input1 (copy), NumberOfHotbarSlots (upval), List (upval), Humanoid1 (upval), HopperBin (upval), T (upval), v4 (upval), UnequipAllTools (upval)
			if Input ~= Input1 then return end
			local A: number = if Input1.KeyCode == Enum.KeyCode.ButtonL1 then -1 else 1
			for i = 1, NumberOfHotbarSlots do
				if not List[i]:IsEquipped() then
					continue
				end
				local NewI = A + i
				local Flag = false
				
				if NumberOfHotbarSlots < NewI then
					NewI = 1
					Flag = true
				elseif NewI < 1 then
					NewI = NumberOfHotbarSlots
					Flag = true
				end
				local Total: number = NewI
				while not List[NewI].Tool do
					NewI += A
					
					if NewI == Total then return end
					if NumberOfHotbarSlots < NewI then
						NewI = 1
						Flag = true
					elseif NewI < 1 then
						NewI = NumberOfHotbarSlots
						Flag = true
					end
				end
				if not Flag then
					List[NewI]:Select()
					
					return
				end
				UnequipAllTools()
				v4 = nil
				
				return
			end
			if v4 and v4.Tool then
				v4:Select()
				
				return
			end
			local NumberOfHotbarSlots1 = A == -1 and NumberOfHotbarSlots or 1
			local NumberOfHotbarSlots2 = if A == -1 then 1 else NumberOfHotbarSlots
			for i = NumberOfHotbarSlots1, NumberOfHotbarSlots2, A do
				if List[i].Tool then
					List[i]:Select()
					break
				end
			end
		end)
	end
end

function getGamepadSwapSlot()
	-- upvalues: List (copy)
	for i = 1, #List do
		if List[i].Frame.BorderSizePixel > 0 then
			return List[i]
		end
	end
end

function changeSlot(GamepadSwapSlot)
	-- upvalues: GamepadService (copy), GuiService (copy), TextButton (ref), NumberOfHotbarSlots (ref)
	local GamepadCursorEnabled = GamepadService.GamepadCursorEnabled
	
	if GamepadSwapSlot.Frame == GuiService.SelectedCoreObject and not GamepadCursorEnabled then
		local GamepadSwapSlot1 = getGamepadSwapSlot()
		
		if not GamepadSwapSlot1 then
			local Size = GamepadSwapSlot.Frame.Size
			local Position = GamepadSwapSlot.Frame.Position
			GamepadSwapSlot.Frame:TweenSizeAndPositionInternal(Size + UDim2.new(0, 10, 0, 10), Position - UDim2.new(0, 5, 0, 5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, function()
				-- upvalues: GamepadSwapSlot (copy), Size (copy), Position (copy)
				GamepadSwapSlot.Frame:TweenSizeAndPositionInternal(Size, Position, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.1, true)
			end)
			GamepadSwapSlot.Frame.BorderSizePixel = 3
			TextButton.SelectionImageObject.Visible = true
			
			return
		end
		GamepadSwapSlot1.Frame.BorderSizePixel = 0
		
		if GamepadSwapSlot1 ~= GamepadSwapSlot then
			GamepadSwapSlot:Swap(GamepadSwapSlot1)
			TextButton.SelectionImageObject.Visible = false
			
			if NumberOfHotbarSlots < GamepadSwapSlot.Index and not GamepadSwapSlot.Tool then
				if GuiService.SelectedCoreObject == GamepadSwapSlot.Frame then
					GuiService.SelectedCoreObject = GamepadSwapSlot1.Frame
				end
				GamepadSwapSlot:Delete()
			end
			if NumberOfHotbarSlots < GamepadSwapSlot1.Index and not GamepadSwapSlot1.Tool then
				if GuiService.SelectedCoreObject == GamepadSwapSlot1.Frame then
					GuiService.SelectedCoreObject = GamepadSwapSlot.Frame
				end
				GamepadSwapSlot1:Delete()
			end
		end
	else
		GamepadSwapSlot:Select()
		TextButton.SelectionImageObject.Visible = false
	end
end

function enableGamepadInventoryControl()
	-- upvalues: Frame (ref), Humanoid (copy), ContextActionService (copy), v102 (copy), GuiService (copy), Parent1 (ref)
	local function v248(_, InputState, _)
		-- upvalues: Frame (upval), Humanoid (upval)
		if InputState ~= Enum.UserInputState.Begin then return end
		if getGamepadSwapSlot() then
			local GamepadSwapSlot = getGamepadSwapSlot()
			
			if GamepadSwapSlot then
				GamepadSwapSlot.Frame.BorderSizePixel = 0
			end
		elseif Frame.Visible then
			Humanoid.OpenClose()
		end
	end
	
	ContextActionService:BindAction("RBXBackpackHasGamepadFocus", v102, false, Enum.UserInputType.Gamepad1)
	ContextActionService:BindAction("RBXCloseInventory", v248, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart)
	GuiService.SelectedCoreObject = Parent1:FindFirstChild("1")
end

function disableGamepadInventoryControl()
	-- upvalues: NumberOfHotbarSlots (ref), List (copy), GuiService (copy), Parent (ref)
	unbindAllGamepadEquipActions()
	
	for i = 1, NumberOfHotbarSlots do
		local Item = List[i]
		
		if Item and Item.Frame then
			Item.Frame.BorderSizePixel = 0
		end
	end
	if GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(Parent) then
		GuiService.SelectedCoreObject = nil
	end
end

local function bindBackpackHotbarAction()
	-- upvalues: v3 (ref), Flag (ref), ContextActionService (copy)
	if v3 and not Flag then
		Flag = true
		ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
	end
end

local function unbindBackpackHotbarAction()
	-- upvalues: Flag (ref), ContextActionService (copy)
	disableGamepadInventoryControl()
	Flag = false
	ContextActionService:UnbindAction("RBXHotbarEquip")
end

function gamepadDisconnected()
	-- upvalues: VRService (copy), Flag4 (ref)
	if not VRService.VREnabled then
		Flag4 = false
		disableGamepadInventoryControl()
	end
end

function gamepadConnected()
	-- upvalues: VRService (copy), Flag4 (ref), FFlagStudioDeviceSimVRSwitchFixes (copy), GuiService (copy), Parent (ref), Count (ref), v3 (ref), Flag (ref), ContextActionService (copy), Frame (ref)
	if not VRService.VREnabled then
		Flag4 = true
		
		if FFlagStudioDeviceSimVRSwitchFixes then
			GuiService:RemoveSelectionGroup("RBXBackpackSelection")
		end
		GuiService:AddSelectionParent("RBXBackpackSelection", Parent)
		
		if Count >= 1 and v3 and not Flag then
			Flag = true
			ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
		end
		if Frame.Visible then
			enableGamepadInventoryControl()
		end
	end
end

local function OnCoreGuiChanged(CoreGuiType, Enabled)
	-- upvalues: v1 (ref), v3 (ref), FFlagMountCoreGuiBackpackModule (copy), Parent (ref), RobloxGui (copy), List1 (copy), GuiService (copy), Count (ref), Flag (ref), ContextActionService (copy)
	if CoreGuiType == Enum.CoreGuiType.Backpack or CoreGuiType == Enum.CoreGuiType.All then
		local v9 = Enabled and v1
		v3 = v9
		
		if FFlagMountCoreGuiBackpackModule then
			if v9 then
				Parent.Parent = RobloxGui
			else
				Parent.Parent = nil
			end
		else
			Parent.Visible = v9
		end
		for _, Value in pairs(List1) do
			if v9 then
				GuiService:AddKey(Value)
			else
				GuiService:RemoveKey(Value)
			end
		end
		if not v9 then
			disableGamepadInventoryControl()
			Flag = false
			ContextActionService:UnbindAction("RBXHotbarEquip")
		elseif Count >= 1 and v3 and not Flag then
			Flag = true
			ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
		end
	end
end

local function MakeVRRoundButton(Name, Image)
	-- upvalues: NewGui (copy)
	local ImageButton = NewGui("ImageButton", Name)
	ImageButton.Size = UDim2.new(0, 40, 0, 40)
	ImageButton.Image = "rbxasset://textures/ui/Keyboard/close_button_background.png"
	local ImageLabel = NewGui("ImageLabel", "Icon")
	ImageLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel.Position = UDim2.new(0.25, 0, 0.25, 0)
	ImageLabel.Image = Image
	ImageLabel.Parent = ImageButton
	local ImageLabel1 = NewGui("ImageLabel", "Selection")
	ImageLabel1.Size = UDim2.new(0.9, 0, 0.9, 0)
	ImageLabel1.Position = UDim2.new(0.05, 0, 0.05, 0)
	ImageLabel1.Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png"
	ImageButton.SelectionImageObject = ImageLabel1
	
	return ImageButton, ImageLabel, ImageLabel1
end

Parent = NewGui("Frame", "Backpack")

if FFlagMountCoreGuiBackpackModule then
	if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack) then
		Parent.Parent = RobloxGui
	end
else
	Parent.Visible = false
	Parent.Parent = RobloxGui
end
Parent1 = NewGui("Frame", "Hotbar")
Parent1.Parent = Parent

for i = 1, NumberOfHotbarSlots do
	local Slot = MakeSlot(Parent1, i)
	Slot.Frame.Visible = false
	
	if not v2 then
		v2 = Slot
	end
end
Image = NewGui("ImageButton", "OpenInventory")
Image.Size = UDim2.new(0, 30, 0, 30)
Image.Image = "rbxasset://textures/ui/Backpack/ScrollUpArrow.png"
Image.MouseButton1Click:connect(function()
	-- upvalues: Humanoid (copy)
	Humanoid.OpenClose()
end)
Image.SelectionGained:connect(function()
	-- upvalues: Image (ref), _Color3_4 (copy)
	Image.ImageColor3 = _Color3_4
end)
Image.SelectionLost:connect(function()
	-- upvalues: Image (ref)
	Image.ImageColor3 = Color3.new(1, 1, 1)
end)
local Frame1 = NewGui("Frame", "Selection")
Frame1.Visible = false
Image.SelectionImageObject = Frame1
local CloseInventory = MakeVRRoundButton("CloseInventory", "rbxasset://textures/ui/Keyboard/close_button_icon.png")
CloseInventory.Position = UDim2.new(0, 0, 0, -50)
CloseInventory.MouseButton1Click:connect(function()
	-- upvalues: Frame (ref), Humanoid (copy)
	if Frame.Visible then
		Humanoid.OpenClose()
	end
end)
LeftBumperButton = NewGui("ImageLabel", "LeftBumper")
LeftBumperButton.Size = UDim2.new(0, 40, 0, 40)
LeftBumperButton.Position = UDim2.new(0, -LeftBumperButton.Size.X.Offset, 0.5, -LeftBumperButton.Size.Y.Offset / 2)
RightBumperButton = NewGui("ImageLabel", "RightBumper")
RightBumperButton.Size = UDim2.new(0, 40, 0, 40)
RightBumperButton.Position = UDim2.new(1, 0, 0.5, -RightBumperButton.Size.Y.Offset / 2)
Frame = NewGui("Frame", "Inventory")
Frame.BackgroundTransparency = ScaledPreferredTransparency
Frame.BackgroundColor3 = _Color3
Frame.Active = true
Frame.Visible = false
Frame.Parent = Parent
TextButton = NewGui("TextButton", "VRInventorySelector")
TextButton.Position = UDim2.new(0, 0, 0, 0)
TextButton.Size = UDim2.new(1, 0, 1, 0)
TextButton.BackgroundTransparency = 1
TextButton.Text = ""
TextButton.Parent = Frame
local ImageLabel = NewGui("ImageLabel", "Selector")
ImageLabel.Size = UDim2.new(1, 0, 1, 0)
ImageLabel.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
ImageLabel.ScaleType = Enum.ScaleType.Slice
ImageLabel.SliceCenter = Rect.new(12, 12, 52, 52)
ImageLabel.Visible = false
TextButton.SelectionImageObject = ImageLabel
ScrollFrame = NewGui("ScrollingFrame", "ScrollingFrame")
ScrollFrame.Selectable = false
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.Parent = Frame
Parent3 = NewGui("Frame", "UIGridFrame")
Parent3.Selectable = false
Parent3.Size = UDim2.new(1, -10, 1, 0)
Parent3.Position = UDim2.new(0, 5, 0, 0)
Parent3.Parent = ScrollFrame
local GridLayout = Instance.new("UIGridLayout")
GridLayout.SortOrder = Enum.SortOrder.LayoutOrder
GridLayout.CellSize = UDim2.new(0, XOffset, 0, XOffset)
GridLayout.CellPadding = UDim2.new(0, 5, 0, 5)
GridLayout.Parent = Parent3
ScrollUpButton = MakeVRRoundButton("ScrollUpButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
ScrollUpButton.Size = UDim2.new(0, 34, 0, 34)
ScrollUpButton.Position = UDim2.new(0.5, -ScrollUpButton.Size.X.Offset / 2, 0, 43)
ScrollUpButton.Icon.Position -= UDim2.new(0, 0, 0, 2)
ScrollUpButton.MouseButton1Click:connect(function()
	-- upvalues: ScrollFrame (ref), XOffset (ref), Clamp (copy)
	ScrollFrame.CanvasPosition = Vector2.new(ScrollFrame.CanvasPosition.X, Clamp(0, ScrollFrame.CanvasSize.Y.Offset - ScrollFrame.AbsoluteWindowSize.Y, ScrollFrame.CanvasPosition.Y - (XOffset + 5)))
end)
ScrollDownButton = MakeVRRoundButton("ScrollDownButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
ScrollDownButton.Rotation = 180
ScrollDownButton.Icon.Position -= UDim2.new(0, 0, 0, 2)
ScrollDownButton.Size = UDim2.new(0, 34, 0, 34)
ScrollDownButton.Position = UDim2.new(0.5, -ScrollDownButton.Size.X.Offset / 2, 1, -ScrollDownButton.Size.Y.Offset - 3)
ScrollDownButton.MouseButton1Click:connect(function()
	-- upvalues: ScrollFrame (ref), XOffset (ref), Clamp (copy)
	ScrollFrame.CanvasPosition = Vector2.new(ScrollFrame.CanvasPosition.X, Clamp(0, ScrollFrame.CanvasSize.Y.Offset - ScrollFrame.AbsoluteWindowSize.Y, ScrollFrame.CanvasPosition.Y + (XOffset + 5)))
end)
ScrollFrame.Changed:connect(function(p11)
	-- upvalues: ScrollFrame (ref), ScrollUpButton (ref), ScrollDownButton (ref)
	if p11 == "AbsoluteWindowSize" or p11 == "CanvasPosition" or p11 == "CanvasSize" then
		local IsYBelow = ScrollFrame.CanvasPosition.Y < ScrollFrame.CanvasSize.Y.Offset - ScrollFrame.AbsoluteWindowSize.Y
		ScrollUpButton.Visible = ScrollFrame.CanvasPosition.Y ~= 0
		ScrollDownButton.Visible = IsYBelow
	end
end)
UpdateBackpackLayout()
local Frame11 = CreateFunction("Frame")({
	Name = "GamepadHintsFrame",
	BackgroundTransparency = 1,
	Visible = false,
	Size = UDim2.new(0, Parent1.Size.X.Offset, 0, if NoFFlagResponsiveUnitsDeprecateTenFoot then 95 else 60),
	Parent = Parent
})

local function addGamepadHint(Str, Str1, Text)
	-- upvalues: CreateFunction (copy), Frame11 (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy)
	local Parent = CreateFunction("Frame")({
		Name = "HintFrame",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, -5),
		Position = UDim2.new(0, 0, 0, 0),
		Parent = Frame11
	})
	local _ = CreateFunction("ImageLabel")({
		Name = "HintImage",
		BackgroundTransparency = 1,
		Size = NoFFlagResponsiveUnitsDeprecateTenFoot and UDim2.new(0, 90, 0, 90) or UDim2.new(0, 60, 0, 60),
		Image = NoFFlagResponsiveUnitsDeprecateTenFoot and Str1 or Str,
		Parent = Parent
	})
	local Label = CreateFunction("TextLabel")({
		Name = "HintText",
		BackgroundTransparency = 1,
		TextWrapped = true,
		Position = UDim2.new(0, if NoFFlagResponsiveUnitsDeprecateTenFoot then 100 else 70, 0, 0),
		Size = UDim2.new(1, -(if NoFFlagResponsiveUnitsDeprecateTenFoot then 100 else 70), 1, 0),
		Font = Enum.Font.SourceSansBold,
		FontSize = NoFFlagResponsiveUnitsDeprecateTenFoot and Enum.FontSize.Size36 or Enum.FontSize.Size24,
		Text = Text,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = Parent
	})
	Instance.new("UITextSizeConstraint", Label).MaxTextSize = Label.TextSize
end

local function resizeGamepadHintsFrame()
	-- upvalues: Frame11 (copy), Parent1 (ref), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), Frame (ref)
	Frame11.Size = UDim2.new(Parent1.Size.X.Scale, Parent1.Size.X.Offset, 0, if NoFFlagResponsiveUnitsDeprecateTenFoot then 95 else 60)
	Frame11.Position = UDim2.new(Parent1.Position.X.Scale, Parent1.Position.X.Offset, Frame.Position.Y.Scale, Frame.Position.Y.Offset - Frame11.Size.Y.Offset)
	local NewOffset = 0
	local Children = Frame11:GetChildren()
	
	for i = 1, #Children do
		Children[i].Size = UDim2.new(1, 0, 1, -5)
		Children[i].Position = UDim2.new(0, 0, 0, 0)
		NewOffset += Children[i].HintText.Position.X.Offset + Children[i].HintText.TextBounds.X
	end
	local XRatio = (Frame11.AbsoluteSize.X - NewOffset) / (#Children - 1)
	
	for i = 1, #Children do
		Children[i].Position = i == 1 and UDim2.new(0, 0, 0, 0) or UDim2.new(0, Children[i - 1].Position.X.Offset + Children[i - 1].Size.X.Offset + XRatio, 0, 0)
		Children[i].Size = UDim2.new(0, Children[i].HintText.Position.X.Offset + Children[i].HintText.TextBounds.X, 1, -5)
	end
end

addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonX.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonX@2x.png", "Remove From Hotbar")
addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonA@2x.png", "Select/Swap")
addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonB@2x.png", "Close Backpack")
local Frame2 = NewGui("Frame", "Search")
Frame2.BackgroundColor3 = _Color3_5
Frame2.BackgroundTransparency = ScaledPreferredTransparency2
Frame2.Size = UDim2.new(0, 190, 0, 30)
Frame2.Position = UDim2.new(1, -Frame2.Size.X.Offset - 5, 0, 5)
Frame2.Parent = Frame
local TextBox = NewGui("TextBox", "TextBox")
TextBox.Text = InGameUnknownNamespaceBackpackSearch
TextBox.ClearTextOnFocus = false
TextBox.FontSize = Enum.FontSize.Size24
TextBox.TextXAlignment = Enum.TextXAlignment.Left
TextBox.Size = Frame2.Size - UDim2.new(0, 0, 0, 0)
TextBox.Position = UDim2.new(0, 0, 0, 0)
TextBox.Parent = Frame2
local TextButton1 = NewGui("TextButton", "X")
TextButton1.Text = "x"
TextButton1.TextColor3 = _Color3_2
TextButton1.FontSize = Enum.FontSize.Size24
TextButton1.TextYAlignment = Enum.TextYAlignment.Bottom
TextButton1.BackgroundColor3 = _Color3_5
TextButton1.BackgroundTransparency = 0
TextButton1.Size = UDim2.new(0, Frame2.Size.Y.Offset - 10, 0, Frame2.Size.Y.Offset - 10)
TextButton1.Position = UDim2.new(1, -TextButton1.Size.X.Offset - 10, 0.5, -TextButton1.Size.Y.Offset / 2)
TextButton1.ZIndex = 0
TextButton1.Visible = false
TextButton1.BorderSizePixel = 0
TextButton1.Parent = Frame2

local function search()
	-- upvalues: TextBox (copy), NumberOfHotbarSlots (ref), List (copy), Frame (ref), Flag3 (ref), Parent3 (ref), ScrollFrame (ref), UpdateScrollingFrameCanvasSize (copy), TextButton1 (copy)
	local T = {}
	
	for Text in TextBox.Text:gmatch("%S+") do
		T[Text:lower()] = true
	end
	local List1 = {}
	
	for i = NumberOfHotbarSlots + 1, #List do
		local Item = List[i]
		table.insert(List1, { Item, (Item:CheckTerms(T)) })
		Item.Frame.Visible = false
		Item.Frame.Parent = Frame
	end
	table.sort(List1, function(Entry1, Entry): boolean
		return Entry[2] < Entry1[2]
	end)
	Flag3 = true
	local Count = 0
	
	for _, Value in ipairs(List1) do
		local v10 = Value[1]
		
		if Value[2] > 0 then
			v10.Frame.Visible = true
			v10.Frame.Parent = Parent3
			v10.Frame.LayoutOrder = NumberOfHotbarSlots + Count
			Count += 1
		end
	end
	ScrollFrame.CanvasPosition = Vector2.new(0, 0)
	UpdateScrollingFrameCanvasSize()
	TextButton1.ZIndex = 3
end

local function clearResults()
	-- upvalues: TextButton1 (copy), Flag3 (ref), NumberOfHotbarSlots (ref), List (copy), Parent3 (ref), UpdateScrollingFrameCanvasSize (copy)
	if TextButton1.ZIndex > 0 then
		Flag3 = false
		
		for i = NumberOfHotbarSlots + 1, #List do
			local Item = List[i]
			Item.Frame.LayoutOrder = Item.Index
			Item.Frame.Parent = Parent3
			Item.Frame.Visible = true
		end
		TextButton1.ZIndex = 0
	end
	UpdateScrollingFrameCanvasSize()
end

local function reset() --[[ Line: 1718 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: clearResults (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (ref)
	clearResults()
	TextBox.Text = InGameUnknownNamespaceBackpackSearch
end

local function onChanged(p11)
	-- upvalues: TextBox (copy), clearResults (copy), InGameUnknownNamespaceBackpackSearch (ref), search (copy), TextButton1 (copy)
	if p11 == "Text" then
		local Text = TextBox.Text
		
		if Text == "" then
			clearResults()
		elseif Text ~= InGameUnknownNamespaceBackpackSearch then
			search()
		end
		TextButton1.Visible = Text ~= "" and Text ~= InGameUnknownNamespaceBackpackSearch
	end
end

local function focusLost(EnterPressed)
	-- upvalues: search (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (ref)
	if EnterPressed then
		search()
		
		return
	end
	if TextBox.Text == "" then
		TextBox.Text = InGameUnknownNamespaceBackpackSearch
	end
end

TextBox.Focused:connect(function()
	-- upvalues: TextBox (copy), InGameUnknownNamespaceBackpackSearch (ref)
	if TextBox.Text == InGameUnknownNamespaceBackpackSearch then
		TextBox.Text = ""
	end
end)
TextButton1.MouseButton1Click:connect(reset)
TextBox.Changed:connect(onChanged)
TextBox.FocusLost:connect(focusLost)
Humanoid.StateChanged.Event:connect(function(Modal)
	-- upvalues: TextButton1 (copy), clearResults (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (ref), reset (copy)
	TextButton1.Modal = Modal
	
	if not Modal then
		reset()
	end
end)

T1[Enum.KeyCode.Escape.Value] = function(p11)
	-- upvalues: clearResults (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (ref), Frame (ref), Humanoid (copy), reset (copy)
	if p11 then
		reset()
		
		return
	end
	if Frame.Visible then
		Humanoid.OpenClose()
	end
end

UserInputService.LastInputTypeChanged:connect(function(LastInputType)
	-- upvalues: VRService (copy), Frame2 (copy)
	if LastInputType == Enum.UserInputType.Gamepad1 and not VRService.VREnabled then
		Frame2.Visible = false
	else
		Frame2.Visible = true
	end
end)

local function v131(_, InputState, _)
	-- upvalues: GuiService (copy), NumberOfHotbarSlots (ref), List (copy)
	if InputState ~= Enum.UserInputState.Begin then return end
	if not GuiService.SelectedCoreObject then return end
	for i = 1, NumberOfHotbarSlots do
		if List[i].Frame == GuiService.SelectedCoreObject and List[i].Tool then
			List[i]:MoveToInventory()
			break
		end
	end
end

local function openClose()
	-- upvalues: T2 (copy), Frame (ref), AdjustHotbarFrames (copy), Parent1 (ref), NumberOfHotbarSlots (ref), List (copy), Flag4 (ref), Set (copy), UserInputService (copy), resizeGamepadHintsFrame (copy), Frame11 (copy), ContextActionService (copy), v131 (copy), Humanoid (copy)
	if not next(T2) then
		Frame.Visible = not Frame.Visible
		local Visible = Frame.Visible
		AdjustHotbarFrames()
		Parent1.Active = not Parent1.Active
		
		for i = 1, NumberOfHotbarSlots do
			List[i]:SetClickability(not Visible)
		end
	end
	if Frame.Visible then
		if Flag4 then
			if Set[UserInputService:GetLastInputType()] then
				resizeGamepadHintsFrame()
				Frame11.Visible = true
			end
			enableGamepadInventoryControl()
		end
	else
		if Flag4 then
			Frame11.Visible = false
		end
		disableGamepadInventoryControl()
	end
	if Frame.Visible then
		ContextActionService:BindAction("RBXRemoveSlot", v131, false, Enum.KeyCode.ButtonX)
	else
		ContextActionService:UnbindAction("RBXRemoveSlot")
	end
	Humanoid.IsOpen = Frame.Visible
	Humanoid.StateChanged:Fire(Frame.Visible)
end

T1[Value] = function()
	-- upvalues: GuiService (copy), openClose (copy)
	if not GuiService.MenuIsOpen then
		openClose()
	end
end

Humanoid.OpenClose = openClose
while not LocalPlayer do
	wait()
	LocalPlayer = Players.LocalPlayer
end
LocalPlayer.CharacterAdded:connect(OnCharacterAdded)

if LocalPlayer.Character then
	OnCharacterAdded(LocalPlayer.Character)
end
for i = 0, 9 do
	table.insert(List1, (tostring(i)))
end
table.insert(List1, "`")
UserInputService.InputBegan:connect(OnInputBegan)
UserInputService.TextBoxFocused:connect(function()
	-- upvalues: Flag2 (ref)
	Flag2 = true
end)
UserInputService.TextBoxFocusReleased:connect(function()
	-- upvalues: Flag2 (ref)
	Flag2 = false
end)

T1[Value2] = function()
	-- upvalues: HopperBin (ref), Humanoid1 (ref), T (copy)
	if HopperBin and Humanoid1 then
		Humanoid1:UnequipTools()
		
		if HopperBin then
			HopperBin:ToggleSelect()
			T[HopperBin]:UpdateEquipView()
			HopperBin = nil
		end
	end
end

UserInputService.Changed:connect(OnUISChanged)
local NoVREnabled: boolean = UserInputService.KeyboardEnabled and not VRService.VREnabled
for i = 1, NumberOfHotbarSlots do
	List[i]:TurnNumber(NoVREnabled)
end
if UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
	gamepadConnected()
end
UserInputService.GamepadConnected:connect(function(GamepadNum)
	if GamepadNum == Enum.UserInputType.Gamepad1 then
		gamepadConnected()
	end
end)
UserInputService.GamepadDisconnected:connect(function(GamepadNum)
	if GamepadNum == Enum.UserInputType.Gamepad1 then
		gamepadDisconnected()
	end
end)

function Humanoid:TopbarEnabledChanged(TopBarCoreGuiEnabled)
	-- upvalues: v1 (ref), OnCoreGuiChanged (copy), StarterGui (copy)
	v1 = TopBarCoreGuiEnabled
	OnCoreGuiChanged(Enum.CoreGuiType.Backpack, StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack))
end

if FFlagTopBarSignalizeSetCores then
	Humanoid.disposeEffect = SignalsModule.createEffect(function(p11)
		-- upvalues: InExperienceTopBarModule (copy), Humanoid (copy)
		local GetTopBarStoreFunction = InExperienceTopBarModule.Stores.GetTopBarStore
		
		if GetTopBarStoreFunction then
			Humanoid:TopbarEnabledChanged(GetTopBarStoreFunction(p11).getTopBarCoreGuiEnabled(p11))
		end
	end)
end
StarterGui.CoreGuiChangedSignal:connect(OnCoreGuiChanged)
local Backpack1 = Enum.CoreGuiType.Backpack
local Health = Enum.CoreGuiType.Health
OnCoreGuiChanged(Backpack1, StarterGui:GetCoreGuiEnabled(Backpack1))
OnCoreGuiChanged(Health, StarterGui:GetCoreGuiEnabled(Health))

if EnableHotbarHide then
	SettingsShowSignal:connect(function(p11)
		-- upvalues: Humanoid (copy), AdjustHotbarFrames (copy)
		if not p11 then
			AdjustHotbarFrames(false)
		elseif Humanoid.IsHotbarVisible then
			AdjustHotbarFrames(true)
		end
	end)
end
GuiService.MenuOpened:Connect(function()
	-- upvalues: Humanoid (copy), IsInExperienceUIVREnabled (copy), InExperienceUIVRIXP (copy), VRService (copy)
	if Humanoid.IsOpen and (not IsInExperienceUIVREnabled or InExperienceUIVRIXP:isMovePanelToCenter() or not VRService.VREnabled) then
		Humanoid.OpenClose()
	end
end)
InExperienceAppChatModalModule.default.visibilitySignal.Event:Connect(function(p11)
	-- upvalues: Humanoid (copy)
	if p11 and Humanoid.IsOpen then
		Humanoid.OpenClose()
	end
end)
UserGameSettings:GetPropertyChangedSignal("PreferredTransparency"):connect(function()
	-- upvalues: UserGameSettings (copy), ScaledPreferredTransparency (ref), Frame (ref), ScaledPreferredTransparency1 (ref), List (copy), ScaledPreferredTransparency2 (ref), Frame2 (copy)
	local PreferredTransparency: number = UserGameSettings.PreferredTransparency
	ScaledPreferredTransparency = 0.5 * UserGameSettings.PreferredTransparency
	Frame.BackgroundTransparency = ScaledPreferredTransparency
	ScaledPreferredTransparency1 = 0.5 * PreferredTransparency
	
	for _, Value in ipairs(List) do
		Value.Frame.BackgroundTransparency = ScaledPreferredTransparency1
	end
	ScaledPreferredTransparency2 = 0.15 * UserGameSettings.PreferredTransparency
	Frame2.BackgroundTransparency = ScaledPreferredTransparency2
end)

return Humanoid