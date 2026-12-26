-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 54.5ms ]]

local Parent = script:FindFirstAncestor("Backpack").Parent
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Modules = RobloxGui.Modules
local SignalsModule = require(Parent.Signals)
local InExperienceTopBarModule = require(Parent.InExperienceTopBar)
local SettingsShowSignal = require(Parent.CoreScriptsCommon).SettingsShowSignal
local InExperienceAppChatModalModule = require(Parent.AppChat.InExperienceAppChatModal)
local FFlagMountCoreGuiBackpackModule = require(Modules.Flags.FFlagMountCoreGuiBackpack)
local IsInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local FFlagTopBarSignalizeSetCores = InExperienceTopBarModule.Flags.FFlagTopBarSignalizeSetCores
local RobloxTranslatorModule = require(Parent.RobloxTranslator)
local ResponsiveModule = require(Parent.Responsive)
local FFlagBackpackResponsiveUnits = require(Parent.SharedFlags).FFlagBackpackResponsiveUnits
local SystemModule = require(Parent.System)
local EnableHotbarHide = game:DefineFastFlag("EnableHotbarHide", false)
local FFlagStudioDeviceSimVRSwitchFixes = require(Parent.SharedFlags).FFlagStudioDeviceSimVRSwitchFixes
local Module = {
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
local FFlagResponsiveUnitsDeprecateTenFoot = require(Parent.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local NoFFlagResponsiveUnitsDeprecateTenFoot: boolean = require(RobloxGui.Modules.TenFootInterface):IsEnabled() and not FFlagResponsiveUnitsDeprecateTenFoot
local CreateFunction = require(Parent.AppCommonLib).Create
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
local Frame = nil
local Frame1 = nil
local ImageButton = nil
local CloseInventory = nil
local Frame2 = nil
local TextButton = nil
local ScrollingFrame = nil
local Frame3 = nil
local GridLayout = nil
local ScrollUpButton = nil
local ScrollDownButton = nil
local Parent1 = nil
local Humanoid = nil
local Backpack = nil
local List = {}
local v2 = nil
local Tbl = {}
local Tbl1 = {}
local Tbl2 = {}
local Count = 0
local HopperBin = nil
local Flag1 = false
local Flag2 = false
local Flag3 = false
local Flag4 = false
local List1 = {}
local List2 = {}
local List3 = {}
local Flag5 = false
local CurrentTime = 0
local NumberOfHotbarSlots: number = if IsXBelow then 3 else 10
local A: number = if IsXBelow then 2 else 4
local v3 = nil
local v4 = nil
Module.BackpackEmpty = CreateFunction("BindableEvent")({ Name = "BackpackEmpty" })
Module.BackpackItemAdded = CreateFunction("BindableEvent")({ Name = "BackpackAdded" })
Module.BackpackItemRemoved = CreateFunction("BindableEvent")({ Name = "BackpackRemoved" })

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

function Module.IsInventoryEmpty(): boolean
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
	-- upvalues: Frame2 (ref), NumberOfHotbarSlots (ref), Count (ref), EnableHotbarHide (copy), List (copy), ImageButton (ref), Module (copy)
	if not Frame2 then return end
	local Visible = Frame2.Visible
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
	if ImageButton then
		local Image = ImageButton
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
		Image.Visible = NoVisible
		ImageButton.Position = UDim2.new(0.5, -15, 1, if NoP2 then -110 else -50)
	end
	Module.IsHotbarVisible = NoP2
end

local function UpdateScrollingFrameCanvasSize()
	-- upvalues: ScrollingFrame (ref), Frame3 (ref), XOffset (ref)
	if ScrollingFrame and Frame3 then
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, math.ceil((#Frame3:GetChildren() - 1) / math.floor(ScrollingFrame.AbsoluteSize.X / (XOffset + 5))) * (XOffset + 5) + 5)
	end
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
	-- upvalues: Frame1 (ref), Frame2 (ref), NumberOfHotbarSlots (ref), XOffset (ref), A (copy), ScrollingFrame (ref), AdjustHotbarFrames (copy), AdjustInventoryFrames (copy)
	if not Frame1 or not Frame2 then return end
	Frame1.Size = UDim2.new(0, 5 + NumberOfHotbarSlots * (XOffset + 5), 0, XOffset + 5 + 5)
	Frame1.Position = UDim2.new(0.5, -Frame1.Size.X.Offset / 2, 1, -Frame1.Size.Y.Offset)
	Frame2.Size = UDim2.new(0, Frame1.Size.X.Offset, 0, Frame1.Size.Y.Offset * A + 40)
	Frame2.Position = UDim2.new(0.5, -Frame2.Size.X.Offset / 2, 1, Frame1.Position.Y.Offset - Frame2.Size.Y.Offset)
	
	if ScrollingFrame then
		ScrollingFrame.Size = UDim2.new(1, ScrollingFrame.ScrollBarThickness + 1, 1, -40)
		ScrollingFrame.Position = UDim2.new(0, 0, 0, 40)
	end
	AdjustHotbarFrames()
	AdjustInventoryFrames()
end

local function Clamp(A: number, OffsetDelta: number, YDelta: number): number --[[ Line: 329 | Recovered 2 calls inlined by the compiler ]]
	return (math.min(OffsetDelta, (math.max(A, YDelta))))
end

local function CheckBounds(Frame: Frame, p2, p3): boolean
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	
	return AbsolutePosition.X < p2 and (p2 <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y < p3) and p3 <= AbsolutePosition.Y + AbsoluteSize.Y
end

local function GetOffset(Frame: Frame, Vector) --[[ Line: 339 | Recovered 1 call inlined by the compiler ]]
	return (Frame.AbsolutePosition + Frame.AbsoluteSize / 2 - Vector).magnitude
end

local function DisableActiveHopper()
	-- upvalues: HopperBin (ref), Tbl (copy)
	HopperBin:ToggleSelect()
	Tbl[HopperBin]:UpdateEquipView()
	HopperBin = nil
end

local function UnequipAllTools() --[[ Line: 350 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: Humanoid (ref), HopperBin (ref), Tbl (copy)
	if Humanoid then
		Humanoid:UnequipTools()
		
		if HopperBin then
			HopperBin:ToggleSelect()
			Tbl[HopperBin]:UpdateEquipView()
			HopperBin = nil
		end
	end
end

local function EquipNewTool(HopperBin1)
	-- upvalues: Humanoid (ref), HopperBin (ref), Tbl (copy), Parent1 (ref), UnequipAllTools (copy)
	UnequipAllTools()
	if HopperBin1:IsA("HopperBin") then
		HopperBin1:ToggleSelect()
		Tbl[HopperBin1]:UpdateEquipView()
		HopperBin = HopperBin1
	else
		HopperBin1.Parent = Parent1
	end
end

local function IsEquipped(Tool) --[[ Line: 371 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Parent1 (ref)
	return Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == Parent1)
end

local function MakeSlot(Parent11, p2)
	-- upvalues: List (copy), ScaledPreferredTransparency1 (ref), _Color3_1 (copy), _Color3 (copy), Frame1 (ref), XOffset (ref), GameTranslatorModule (copy), NumberOfHotbarSlots (ref), Frame2 (ref), Count (ref), Flag2 (ref), Flag (ref), ContextActionService (copy), v4 (ref), Tbl (copy), v2 (ref), Parent1 (ref), v3 (ref), NewGui (copy), _Color3_2 (copy), Tbl2 (copy), UpdateScrollingFrameCanvasSize (copy), Humanoid (ref), HopperBin (ref), Backpack (ref), _Color3_3 (copy), MakeSlot (copy), Frame3 (ref), Flag4 (ref), Tbl1 (copy), Value1 (copy), ScrollingFrame (ref), IsEquipped (copy), UnequipAllTools (copy), GetOffset (copy)
	local p3 = p2 or #List + 1
	local Frame = nil
	local Frame4 = nil
	local ImageLabel = nil
	local TextLabel = nil
	local ChangedConnection = nil
	local Frame5 = nil
	local Label = nil
	local TextLabel1 = nil
	
	local function UpdateSlotFading() --[[ Line: 400 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Frame (ref), ScaledPreferredTransparency1 (upval), _Color3_1 (upval), _Color3 (upval)
		Frame.SelectionImageObject = nil
		Frame.BackgroundTransparency = if Frame.Draggable then 0 else ScaledPreferredTransparency1
		Frame.BackgroundColor3 = Frame.Draggable and _Color3_1 or _Color3
	end
	
	local Data = {
		Tool = nil,
		Index = p3,
		Frame = nil,
		Readjust = function(_, Count, A: number)
			-- upvalues: Frame1 (upval), XOffset (upval), Frame (ref)
			Frame.Position = UDim2.new(0, Frame1.Size.X.Offset / 2 - XOffset / 2 + (XOffset + 5) * (Count - (A / 2 + 0.5)), 0, 5)
		end,
		Fill = function(p4, Tool: Tool)
			-- upvalues: ImageLabel (ref), TextLabel (ref), GameTranslatorModule (upval), Label (ref), ChangedConnection (ref), NumberOfHotbarSlots (upval), Frame2 (upval), Frame (ref), Count (upval), Flag2 (upval), Flag (upval), ContextActionService (upval), v4 (upval), Tbl (upval), v2 (upval), List (upval)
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
			local Visible = Frame2.Visible
			
			if not IsIndexBelow or Visible then
				Frame.Draggable = true
			end
			p4:UpdateEquipView()
			
			if IsIndexBelow then
				Count += 1
				
				if Flag2 and Count >= 1 and not Flag then
					Flag = true
					ContextActionService:BindAction("RBXHotbarEquip", v4, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
				end
			end
			Tbl[Tool] = p4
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
			-- upvalues: ChangedConnection (ref), ImageLabel (ref), TextLabel (ref), Label (ref), Frame (ref), NumberOfHotbarSlots (upval), Count (upval), Flag (upval), ContextActionService (upval), Tbl (upval), v2 (upval), List (upval)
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
			Frame.Draggable = false
			p5:UpdateEquipView(true)
			
			if p5.Index <= NumberOfHotbarSlots then
				Count -= 1
				
				if Count < 1 then
					Flag = false
					ContextActionService:UnbindAction("RBXHotbarEquip")
				end
			end
			Tbl[p5.Tool] = nil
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
		-- upvalues: Parent1 (upval), v3 (upval), Data (copy), Frame5 (ref), NewGui (upval), Frame (ref), _Color3_2 (upval), ScaledPreferredTransparency1 (upval), _Color3_1 (upval), _Color3 (upval), UpdateSlotFading (copy), IsEquipped (upval)
		local Flag = false
		
		if p7 then
			Flag = true
		else
			local Tool = p6.Tool
			
			if IsEquipped(Tool) then
				v3 = Data
				
				if not Frame5 then
					Frame5 = NewGui("Frame", "Equipped")
					Frame5.ZIndex = Frame.ZIndex
					
					for _, Value in pairs({
						{ 0.1, 1, 0, 0 },
						{ 0.8, 0.1, 0.1, 0 },
						{ 0.1, 1, 0.9, 0 },
						{ 0.8, 0.1, 0.1, 0.9 }
					}) do
						local Frame1 = NewGui("Frame", "Edge")
						Frame1.BackgroundTransparency = 0
						Frame1.BackgroundColor3 = _Color3_2
						Frame1.Size = UDim2.new(Value[1], 0, Value[2], 0)
						Frame1.Position = UDim2.new(Value[3], 0, Value[4], 0)
						Frame1.ZIndex = Frame5.ZIndex
						Frame1.Parent = Frame5
					end
				end
				Frame5.Parent = Frame
			else
				Flag = true
			end
		end
		if Flag then
			if Frame5 then
				Frame5.Parent = nil
			end
		end
		UpdateSlotFading()
	end
	
	function Data.IsEquipped(p8)
		-- upvalues: Parent1 (upval), IsEquipped (upval)
		local Tool = p8.Tool
		
		return IsEquipped(Tool)
	end
	
	function Data.Delete(p8)
		-- upvalues: Tbl2 (upval), Frame (ref), List (upval), UpdateScrollingFrameCanvasSize (upval)
		Tbl2[Frame] = nil
		Frame:Destroy()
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
		-- upvalues: Frame (ref)
		p9.Index -= 1
		Frame.Name = p9.Index
		Frame.LayoutOrder = p9.Index
	end
	
	function Data:TurnNumber(Visible)
		-- upvalues: TextLabel1 (ref)
		if TextLabel1 then
			TextLabel1.Visible = Visible
		end
	end
	
	function Data.SetClickability(p9, p10)
		-- upvalues: Frame (ref), ScaledPreferredTransparency1 (upval), _Color3_1 (upval), _Color3 (upval), UpdateSlotFading (copy)
		if p9.Tool then
			Frame.Draggable = not p10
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
		-- upvalues: Data (copy), Parent1 (upval), Humanoid (upval), HopperBin (upval), Tbl (upval), Backpack (upval), UnequipAllTools (upval)
		if p10 then return end
		local Tool = Data.Tool
		
		if Tool then
			if not Tool or (not Tool:IsA("HopperBin") or not Tool.Active) and Tool.Parent ~= Parent1 then
				if Tool.Parent == Backpack then
					UnequipAllTools()
					if Tool:IsA("HopperBin") then
						Tool:ToggleSelect()
						Tbl[Tool]:UpdateEquipView()
						HopperBin = Tool
					else
						Tool.Parent = Parent1
					end
				end
			elseif Humanoid then
				Humanoid:UnequipTools()
				
				if HopperBin then
					HopperBin:ToggleSelect()
					Tbl[HopperBin]:UpdateEquipView()
					HopperBin = nil
				end
			end
		end
	end
	
	Frame = NewGui("TextButton", p3)
	Frame.BackgroundColor3 = _Color3
	Frame.BorderColor3 = _Color3_3
	Frame.Text = ""
	Frame.AutoButtonColor = false
	Frame.BorderSizePixel = 0
	Frame.Size = UDim2.new(0, XOffset, 0, XOffset)
	Frame.Active = true
	Frame.Draggable = false
	Frame.BackgroundTransparency = ScaledPreferredTransparency1
	Frame.MouseButton1Click:connect(function()
		-- upvalues: Data (copy)
		changeSlot(Data)
	end)
	Data.Frame = Frame
	local Frame6 = NewGui("Frame", "SelectionObjectClipper")
	Frame6.Visible = false
	Frame6.Parent = Frame
	local ImageLabel1 = NewGui("ImageLabel", "Selector")
	ImageLabel1.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel1.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
	ImageLabel1.ScaleType = Enum.ScaleType.Slice
	ImageLabel1.SliceCenter = Rect.new(12, 12, 52, 52)
	ImageLabel1.Parent = Frame6
	ImageLabel = NewGui("ImageLabel", "Icon")
	ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
	ImageLabel.Position = UDim2.new(0.1, 0, 0.1, 0)
	ImageLabel.Parent = Frame
	TextLabel = NewGui("TextLabel", "ToolName")
	TextLabel.Size = UDim2.new(1, -2, 1, -2)
	TextLabel.Position = UDim2.new(0, 1, 0, 1)
	TextLabel.Parent = Frame
	Data.Frame.LayoutOrder = Data.Index
	
	if p3 <= NumberOfHotbarSlots then
		Label = NewGui("TextLabel", "ToolTip")
		Label.TextWrapped = false
		Label.TextYAlignment = Enum.TextYAlignment.Top
		Label.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
		Label.BackgroundTransparency = 0
		Label.Visible = false
		Label.Parent = Frame
		Frame.MouseEnter:connect(function()
			-- upvalues: Label (ref)
			if Label.Text ~= "" then
				Label.Visible = true
			end
		end)
		Frame.MouseLeave:connect(function()
			-- upvalues: Label (ref)
			Label.Visible = false
		end)
		
		function Data.MoveToInventory(p10)
			-- upvalues: Data (copy), NumberOfHotbarSlots (upval), MakeSlot (upval), Frame3 (upval), Parent1 (upval), Humanoid (upval), HopperBin (upval), Tbl (upval), Flag4 (upval), Frame2 (upval), IsEquipped (upval)
			if Data.Index <= NumberOfHotbarSlots then
				local Tool = Data.Tool
				p10:Clear()
				local Slot = MakeSlot(Frame3)
				Slot:Fill(Tool)
				
				if IsEquipped(Tool) and Humanoid then
					Humanoid:UnequipTools()
					
					if HopperBin then
						HopperBin:ToggleSelect()
						Tbl[HopperBin]:UpdateEquipView()
						HopperBin = nil
					end
				end
				if Flag4 then
					Slot.Frame.Visible = false
					Slot.Parent = Frame2
				end
			end
		end
		
		if p3 < 10 or p3 == NumberOfHotbarSlots then
			local P14_1: number = p3 < 10 and p3 or 0
			TextLabel1 = NewGui("TextLabel", "Number")
			TextLabel1.Text = P14_1
			TextLabel1.Size = UDim2.new(0.15, 0, 0.15, 0)
			TextLabel1.Visible = false
			TextLabel1.Parent = Frame
			
			Tbl1[Value1 + P14_1] = function(p10)
				-- upvalues: Data (copy)
				Data:Select(p10)
			end
		end
	end
	local Position = Frame.Position
	local A = 0
	local Parent2 = nil
	Frame.DragBegin:connect(function(InitialPosition)
		-- upvalues: Tbl2 (upval), Frame (ref), Position (ref), ImageLabel (ref), TextLabel (ref), TextLabel1 (ref), Frame5 (ref), Parent2 (ref), Frame3 (upval), Frame2 (upval), Frame4 (ref), NewGui (upval)
		Tbl2[Frame] = true
		Position = InitialPosition
		Frame.BorderSizePixel = 2
		Frame.ZIndex = 2
		ImageLabel.ZIndex = 2
		TextLabel.ZIndex = 2
		Frame.Parent.ZIndex = 2
		
		if TextLabel1 then
			TextLabel1.ZIndex = 2
		end
		if Frame5 then
			Frame5.ZIndex = 2
			
			for _, Child in pairs(Frame5:GetChildren()) do
				Child.ZIndex = 2
			end
		end
		Parent2 = Frame.Parent
		
		if Parent2 == Frame3 then
			local _ = Frame.AbsolutePosition
			local _UDim2 = UDim2.new(0, Frame.AbsolutePosition.X - Frame2.AbsolutePosition.X, 0, Frame.AbsolutePosition.Y - Frame2.AbsolutePosition.Y)
			Frame.Parent = Frame2
			Frame.Position = _UDim2
			Frame4 = NewGui("Frame", "FakeSlot")
			Frame4.LayoutOrder = Frame.LayoutOrder
			Frame4.Size = Frame.Size
			Frame4.BackgroundTransparency = 1
			Frame4.Parent = Frame3
		end
	end)
	Frame.DragStopped:connect(function(X, Y)
		-- upvalues: Frame4 (ref), Frame (ref), Position (ref), Parent2 (ref), ImageLabel (ref), TextLabel (ref), TextLabel1 (ref), Frame5 (ref), Tbl2 (upval), Data (copy), Frame2 (upval), NumberOfHotbarSlots (upval), A (ref), v2 (upval), Frame1 (upval), List (upval), Parent1 (upval), Humanoid (upval), HopperBin (upval), Tbl (upval), Flag4 (upval), GetOffset (upval), IsEquipped (upval)
		if Frame4 then
			Frame4:Destroy()
		end
		local CurrentTime = tick()
		Frame.Position = Position
		Frame.Parent = Parent2
		Frame.BorderSizePixel = 0
		Frame.ZIndex = 1
		ImageLabel.ZIndex = 1
		TextLabel.ZIndex = 1
		Parent2.ZIndex = 1
		
		if TextLabel1 then
			TextLabel1.ZIndex = 1
		end
		if Frame5 then
			Frame5.ZIndex = 1
			
			for _, Child in pairs(Frame5:GetChildren()) do
				Child.ZIndex = 1
			end
		end
		Tbl2[Frame] = nil
		
		if not Data.Tool then return end
		local Frame3 = Frame2
		local AbsolutePosition = Frame3.AbsolutePosition
		local AbsoluteSize = Frame3.AbsoluteSize
		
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
			local Frame6 = Frame1
			local AbsolutePosition1 = Frame6.AbsolutePosition
			local AbsoluteSize1 = Frame6.AbsoluteSize
			
			if AbsolutePosition1.X < X and (X <= AbsolutePosition1.X + AbsoluteSize1.X and (AbsolutePosition1.Y < Y and Y <= AbsolutePosition1.Y + AbsoluteSize1.Y)) then
				local List1 = { math.huge, nil }
				
				for i = 1, NumberOfHotbarSlots do
					local Item = List[i]
					local Frame7 = Item.Frame
					local Offset = GetOffset(Frame7, Vector2.new(X, Y))
					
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
							if IsEquipped(Tool) and Humanoid then
								Humanoid:UnequipTools()
								
								if HopperBin then
									HopperBin:ToggleSelect()
									Tbl[HopperBin]:UpdateEquipView()
									HopperBin = nil
								end
							end
							if Flag4 then
								Data.Frame.Visible = false
								Data.Frame.Parent = Frame2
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
	Frame.Parent = Parent11
	List[p3] = Data
	
	if NumberOfHotbarSlots < p3 then
		UpdateScrollingFrameCanvasSize()
		
		if ScrollingFrame and Frame2.Visible and not Flag4 then
			ScrollingFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollingFrame.CanvasSize.Y.Offset - ScrollingFrame.AbsoluteSize.Y)))
		end
	end
	return Data
end

local function SetNumberOfHotbarSlots(Value: number)
	-- upvalues: NumberOfHotbarSlots (ref), List (copy), MakeSlot (copy), Frame1 (ref), v2 (ref), Count (ref), UpdateBackpackLayout (copy)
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
					local Slot = MakeSlot(Frame1, i1)
					
					if Tool then
						Slot:Fill(Tool)
					elseif not v2 then
						v2 = Slot
					end
				else
					local Slot1 = MakeSlot(Frame1, i1)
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
	-- upvalues: Frame (ref), Parent1 (ref), Humanoid (ref), CurrentTime (ref), HopperBin (ref), Tbl (copy), Flag1 (ref), LocalPlayer (ref), v2 (ref), MakeSlot (copy), Frame3 (ref), List (copy), Backpack (ref), AdjustHotbarFrames (copy), NumberOfHotbarSlots (ref), Frame2 (ref), Module (copy), UnequipAllTools (copy)
	if not Frame then return end
	if Child:IsA("Tool") or Child:IsA("HopperBin") then
		if Child.Parent == Parent1 then
			CurrentTime = tick()
		end
		if HopperBin and Child.Parent == Parent1 then
			HopperBin:ToggleSelect()
			Tbl[HopperBin]:UpdateEquipView()
			HopperBin = nil
		end
		if not Flag1 and Child.Parent == Parent1 and not Tbl[Child] then
			local StarterGear = LocalPlayer:FindFirstChild("StarterGear")
			
			if StarterGear and StarterGear:FindFirstChild(Child.Name) then
				Flag1 = true
				local v7 = v2 or MakeSlot(Frame3)
				for i = v7.Index, 1, -1 do
					local Item = List[i]
					local IDelta = i - 1
					
					if IDelta > 0 then
						List[IDelta]:Swap(Item)
					else
						Item:Fill(Child)
					end
				end
				for _, Tool in pairs(Parent1:GetChildren()) do
					if Tool:IsA("Tool") and Tool ~= Child then
						Tool.Parent = Backpack
					end
				end
				AdjustHotbarFrames()
				
				return
			end
		end
		local Entry = Tbl[Child]
		
		if Entry then
			Entry:UpdateEquipView()
		else
			local v8 = v2 or MakeSlot(Frame3)
			v8:Fill(Child)
			
			if v8.Index <= NumberOfHotbarSlots and not Frame2.Visible then
				AdjustHotbarFrames()
			end
			if Child:IsA("HopperBin") and Child.Active then
				UnequipAllTools()
				HopperBin = Child
			end
		end
		Module.BackpackItemAdded:Fire()
	elseif Child:IsA("Humanoid") and Child.Parent == Parent1 then
		Humanoid = Child
	end
end

local function OnChildRemoved(Child)
	-- upvalues: Frame (ref), CurrentTime (ref), Parent1 (ref), Backpack (ref), Tbl (copy), NumberOfHotbarSlots (ref), Frame2 (ref), AdjustHotbarFrames (copy), HopperBin (ref), Module (copy), List (copy)
	if not Frame then return end
	if not Child:IsA("Tool") and not Child:IsA("HopperBin") then return end
	CurrentTime = tick()
	local Parent11 = Child.Parent
	
	if Parent11 == Parent1 or Parent11 == Backpack then return end
	local Entry = Tbl[Child]
	
	if Entry then
		Entry:Clear()
		
		if NumberOfHotbarSlots < Entry.Index then
			Entry:Delete()
		elseif not Frame2.Visible then
			AdjustHotbarFrames()
		end
	end
	if Child == HopperBin then
		HopperBin = nil
	end
	Module.BackpackItemRemoved:Fire()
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
		Module.BackpackEmpty:Fire()
	end
end

local function OnCharacterAdded(Character)
	-- upvalues: List (copy), NumberOfHotbarSlots (ref), HopperBin (ref), List2 (ref), Parent1 (ref), OnChildRemoved (copy), OnChildAdded (copy), Backpack (ref), LocalPlayer (ref), AdjustHotbarFrames (copy)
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
	Parent1 = Character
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
	-- upvalues: Flag3 (ref), Flag2 (ref), Value2 (copy), Tbl1 (copy), Frame2 (ref), Module (copy)
	if Input.UserInputType == Enum.UserInputType.Keyboard and not Flag3 and (Flag2 or Input.KeyCode.Value == Value2) then
		local Entry: (any) -> () = Tbl1[Input.KeyCode.Value]
		
		if Entry then
			Entry(GameProcessed)
		end
	end
	local UserInputType = Input.UserInputType
	
	if not GameProcessed and (UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch) and Frame2 and Frame2.Visible then
		Module.OpenClose()
	end
end

local function OnUISChanged(p10)
	-- upvalues: UserInputService (copy), VRService (copy), NumberOfHotbarSlots (ref), List (copy)
	if p10 == "KeyboardEnabled" or p10 == "VREnabled" then
		local NoVREnabled: boolean = UserInputService.KeyboardEnabled and not VRService.VREnabled
		for i = 1, NumberOfHotbarSlots do
			List[i]:TurnNumber(NoVREnabled)
		end
	end
end

local Input = nil
local CurrentTime1 = nil

local function v105() end

local _Vector2 = Vector2.new(0, 0)

function unbindAllGamepadEquipActions()
	-- upvalues: ContextActionService (copy)
	ContextActionService:UnbindAction("RBXBackpackHasGamepadFocus")
	ContextActionService:UnbindAction("RBXCloseInventory")
end

local function setHotbarVisibility(Visible, p11)
	-- upvalues: NumberOfHotbarSlots (ref), List (copy)
	for i = 1, NumberOfHotbarSlots do
		local Item = List[i]
		
		if Item and Item.Frame and (p11 or Item.Tool) then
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
	-- upvalues: getInputDirection (copy), NumberOfHotbarSlots (ref), List (copy), Humanoid (ref), HopperBin (ref), Tbl (copy), UnequipAllTools (copy)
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

v4 = function(_, InputState, InputObject)
	-- upvalues: Input (ref), CurrentTime1 (ref), Humanoid (ref), HopperBin (ref), Tbl (copy), NumberOfHotbarSlots (ref), List (copy), v3 (ref), UnequipAllTools (copy)
	if InputState ~= Enum.UserInputState.Begin then return end
	if Input and (Input.KeyCode == Enum.KeyCode.ButtonR1 and InputObject.KeyCode == Enum.KeyCode.ButtonL1 or Input.KeyCode == Enum.KeyCode.ButtonL1 and InputObject.KeyCode == Enum.KeyCode.ButtonR1) and tick() - CurrentTime1 <= 0.06 then
		UnequipAllTools()
		Input = InputObject
		CurrentTime1 = tick()
	else
		Input = InputObject
		CurrentTime1 = tick()
		delay(0.06, function()
			-- upvalues: Input (upval), InputObject (copy), NumberOfHotbarSlots (upval), List (upval), Humanoid (upval), HopperBin (upval), Tbl (upval), v3 (upval), UnequipAllTools (upval)
			if Input ~= InputObject then return end
			local A: number = if InputObject.KeyCode == Enum.KeyCode.ButtonL1 then -1 else 1
			for i = 1, NumberOfHotbarSlots do
				local Item = List[i]
				
				if not Item then return end
				if not Item:IsEquipped() then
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
				v3 = nil
				
				return
			end
			if v3 and v3.Tool then
				v3:Select()
				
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
		
		if GamepadSwapSlot1 then
			GamepadSwapSlot1.Frame.BorderSizePixel = 0
			
			if GamepadSwapSlot1 ~= GamepadSwapSlot then
				GamepadSwapSlot:Swap(GamepadSwapSlot1)
				
				if TextButton and TextButton.SelectionImageObject then
					TextButton.SelectionImageObject.Visible = false
				end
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
			local Size = GamepadSwapSlot.Frame.Size
			local Position = GamepadSwapSlot.Frame.Position
			GamepadSwapSlot.Frame:TweenSizeAndPositionInternal(Size + UDim2.new(0, 10, 0, 10), Position - UDim2.new(0, 5, 0, 5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, function()
				-- upvalues: GamepadSwapSlot (copy), Size (copy), Position (copy)
				GamepadSwapSlot.Frame:TweenSizeAndPositionInternal(Size, Position, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.1, true)
			end)
			GamepadSwapSlot.Frame.BorderSizePixel = 3
			
			if TextButton and TextButton.SelectionImageObject then
				TextButton.SelectionImageObject.Visible = true
			end
		end
	else
		GamepadSwapSlot:Select()
		
		if TextButton and TextButton.SelectionImageObject then
			TextButton.SelectionImageObject.Visible = false
		end
	end
end

function enableGamepadInventoryControl()
	-- upvalues: Frame2 (ref), Module (copy), ContextActionService (copy), v105 (copy), Frame1 (ref), GuiService (copy)
	local function v230(_, InputState, _)
		-- upvalues: Frame2 (upval), Module (upval)
		if InputState ~= Enum.UserInputState.Begin then return end
		if getGamepadSwapSlot() then
			local GamepadSwapSlot = getGamepadSwapSlot()
			
			if GamepadSwapSlot then
				GamepadSwapSlot.Frame.BorderSizePixel = 0
			end
		elseif Frame2 and Frame2.Visible then
			Module.OpenClose()
		end
	end
	
	ContextActionService:BindAction("RBXBackpackHasGamepadFocus", v105, false, Enum.UserInputType.Gamepad1)
	ContextActionService:BindAction("RBXCloseInventory", v230, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart)
	
	if Frame1 then
		GuiService.SelectedCoreObject = Frame1:FindFirstChild("1")
	end
end

function disableGamepadInventoryControl()
	-- upvalues: NumberOfHotbarSlots (ref), List (copy), Frame (ref), GuiService (copy)
	unbindAllGamepadEquipActions()
	
	for i = 1, NumberOfHotbarSlots do
		local Item = List[i]
		
		if Item and Item.Frame then
			Item.Frame.BorderSizePixel = 0
		end
	end
	if Frame and GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(Frame) then
		GuiService.SelectedCoreObject = nil
	end
end

local function bindBackpackHotbarAction()
	-- upvalues: Flag2 (ref), Flag (ref), ContextActionService (copy), v4 (ref)
	if Flag2 and not Flag then
		Flag = true
		ContextActionService:BindAction("RBXHotbarEquip", v4, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
	end
end

local function unbindBackpackHotbarAction()
	-- upvalues: Flag (ref), ContextActionService (copy)
	disableGamepadInventoryControl()
	Flag = false
	ContextActionService:UnbindAction("RBXHotbarEquip")
end

function gamepadDisconnected()
	-- upvalues: VRService (copy), Flag5 (ref)
	if not VRService.VREnabled then
		Flag5 = false
		disableGamepadInventoryControl()
	end
end

function gamepadConnected()
	-- upvalues: VRService (copy), Flag5 (ref), Frame (ref), FFlagStudioDeviceSimVRSwitchFixes (copy), GuiService (copy), Count (ref), Flag2 (ref), Flag (ref), ContextActionService (copy), v4 (ref), Frame2 (ref)
	if not VRService.VREnabled then
		Flag5 = true
		
		if Frame then
			if FFlagStudioDeviceSimVRSwitchFixes then
				GuiService:RemoveSelectionGroup("RBXBackpackSelection")
			end
			GuiService:AddSelectionParent("RBXBackpackSelection", Frame)
		end
		if Count >= 1 and Flag2 and not Flag then
			Flag = true
			ContextActionService:BindAction("RBXHotbarEquip", v4, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
		end
		if Frame2 and Frame2.Visible then
			enableGamepadInventoryControl()
		end
	end
end

local function setBackpackEnabled(CoreGuiEnabled)
	-- upvalues: v1 (ref), Flag2 (ref), Frame (ref), FFlagMountCoreGuiBackpackModule (copy), RobloxGui (copy), List1 (copy), GuiService (copy), Count (ref), Flag (ref), ContextActionService (copy), v4 (ref)
	local v9 = CoreGuiEnabled and v1
	Flag2 = v9
	
	if Frame then
		if FFlagMountCoreGuiBackpackModule then
			if v9 then
				Frame.Parent = RobloxGui
			else
				Frame.Parent = nil
			end
		else
			Frame.Visible = v9
		end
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
	elseif Count >= 1 and Flag2 and not Flag then
		Flag = true
		ContextActionService:BindAction("RBXHotbarEquip", v4, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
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

function Module.createGui()
	-- upvalues: Frame (ref), NewGui (copy), FFlagMountCoreGuiBackpackModule (copy), StarterGui (copy), RobloxGui (copy), Frame1 (ref), NumberOfHotbarSlots (ref), MakeSlot (copy), v2 (ref), ImageButton (ref), Module (copy), _Color3_4 (copy), CloseInventory (ref), MakeVRRoundButton (copy), Frame2 (ref), ScaledPreferredTransparency (ref), _Color3 (copy), TextButton (ref), ScrollingFrame (ref), Frame3 (ref), GridLayout (ref), XOffset (ref), ScrollUpButton (ref), ScrollDownButton (ref), UpdateBackpackLayout (copy), CreateFunction (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), _Color3_5 (copy), ScaledPreferredTransparency2 (ref), InGameUnknownNamespaceBackpackSearch (ref), _Color3_2 (copy), List (copy), Flag4 (ref), UpdateScrollingFrameCanvasSize (copy), List3 (copy), Tbl1 (copy), VRService (copy), UserInputService (copy), GuiService (copy), Tbl2 (copy), AdjustHotbarFrames (copy), Flag5 (ref), Set (copy), ContextActionService (copy), Value (copy), LocalPlayer (ref), Players (copy), OnCharacterAdded (copy), List1 (copy), OnInputBegan (copy), Flag3 (ref), Value2 (copy), HopperBin (ref), Humanoid (ref), Tbl (copy), OnUISChanged (copy), EnableHotbarHide (copy), SettingsShowSignal (copy), IsInExperienceUIVREnabled (copy), InExperienceUIVRIXP (copy), InExperienceAppChatModalModule (copy), UserGameSettings (copy), ScaledPreferredTransparency1 (ref), Clamp (copy)
	Frame = NewGui("Frame", "Backpack")
	
	if FFlagMountCoreGuiBackpackModule then
		if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack) then
			Frame.Parent = RobloxGui
		end
	else
		Frame.Visible = false
		Frame.Parent = RobloxGui
	end
	Frame1 = NewGui("Frame", "Hotbar")
	Frame1.Parent = Frame
	
	for i = 1, NumberOfHotbarSlots do
		local Slot = MakeSlot(Frame1, i)
		Slot.Frame.Visible = false
		
		if not v2 then
			v2 = Slot
		end
	end
	ImageButton = NewGui("ImageButton", "OpenInventory")
	ImageButton.Size = UDim2.new(0, 30, 0, 30)
	ImageButton.Image = "rbxasset://textures/ui/Backpack/ScrollUpArrow.png"
	ImageButton.MouseButton1Click:connect(function()
		-- upvalues: Module (upval)
		Module.OpenClose()
	end)
	ImageButton.SelectionGained:connect(function()
		-- upvalues: ImageButton (upval), _Color3_4 (upval)
		ImageButton.ImageColor3 = _Color3_4
	end)
	ImageButton.SelectionLost:connect(function()
		-- upvalues: ImageButton (upval)
		ImageButton.ImageColor3 = Color3.new(1, 1, 1)
	end)
	local Frame4 = NewGui("Frame", "Selection")
	Frame4.Visible = false
	ImageButton.SelectionImageObject = Frame4
	CloseInventory = MakeVRRoundButton("CloseInventory", "rbxasset://textures/ui/Keyboard/close_button_icon.png")
	CloseInventory.Position = UDim2.new(0, 0, 0, -50)
	CloseInventory.MouseButton1Click:connect(function()
		-- upvalues: Frame2 (upval), Module (upval)
		if Frame2.Visible then
			Module.OpenClose()
		end
	end)
	local ImageLabel = NewGui("ImageLabel", "LeftBumper")
	ImageLabel.Size = UDim2.new(0, 40, 0, 40)
	ImageLabel.Position = UDim2.new(0, -ImageLabel.Size.X.Offset, 0.5, -ImageLabel.Size.Y.Offset / 2)
	local ImageLabel1 = NewGui("ImageLabel", "RightBumper")
	ImageLabel1.Size = UDim2.new(0, 40, 0, 40)
	ImageLabel1.Position = UDim2.new(1, 0, 0.5, -ImageLabel1.Size.Y.Offset / 2)
	Frame2 = NewGui("Frame", "Inventory")
	Frame2.BackgroundTransparency = ScaledPreferredTransparency
	Frame2.BackgroundColor3 = _Color3
	Frame2.Active = true
	Frame2.Visible = false
	Frame2.Parent = Frame
	TextButton = NewGui("TextButton", "VRInventorySelector")
	TextButton.Position = UDim2.new(0, 0, 0, 0)
	TextButton.Size = UDim2.new(1, 0, 1, 0)
	TextButton.BackgroundTransparency = 1
	TextButton.Text = ""
	TextButton.Parent = Frame2
	local ImageLabel2 = NewGui("ImageLabel", "Selector")
	ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel2.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
	ImageLabel2.ScaleType = Enum.ScaleType.Slice
	ImageLabel2.SliceCenter = Rect.new(12, 12, 52, 52)
	ImageLabel2.Visible = false
	TextButton.SelectionImageObject = ImageLabel2
	ScrollingFrame = NewGui("ScrollingFrame", "ScrollingFrame")
	ScrollingFrame.Selectable = false
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	ScrollingFrame.Parent = Frame2
	Frame3 = NewGui("Frame", "UIGridFrame")
	Frame3.Selectable = false
	Frame3.Size = UDim2.new(1, -10, 1, 0)
	Frame3.Position = UDim2.new(0, 5, 0, 0)
	Frame3.Parent = ScrollingFrame
	GridLayout = Instance.new("UIGridLayout")
	GridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	GridLayout.CellSize = UDim2.new(0, XOffset, 0, XOffset)
	GridLayout.CellPadding = UDim2.new(0, 5, 0, 5)
	GridLayout.Parent = Frame3
	ScrollUpButton = MakeVRRoundButton("ScrollUpButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
	ScrollUpButton.Size = UDim2.new(0, 34, 0, 34)
	ScrollUpButton.Position = UDim2.new(0.5, -ScrollUpButton.Size.X.Offset / 2, 0, 43)
	ScrollUpButton.Icon.Position -= UDim2.new(0, 0, 0, 2)
	ScrollUpButton.MouseButton1Click:connect(function()
		-- upvalues: ScrollingFrame (upval), XOffset (upval), Clamp (upval)
		if ScrollingFrame then
			ScrollingFrame.CanvasPosition = Vector2.new(ScrollingFrame.CanvasPosition.X, Clamp(0, ScrollingFrame.CanvasSize.Y.Offset - ScrollingFrame.AbsoluteWindowSize.Y, ScrollingFrame.CanvasPosition.Y - (XOffset + 5)))
		end
	end)
	ScrollDownButton = MakeVRRoundButton("ScrollDownButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
	ScrollDownButton.Rotation = 180
	ScrollDownButton.Icon.Position -= UDim2.new(0, 0, 0, 2)
	ScrollDownButton.Size = UDim2.new(0, 34, 0, 34)
	ScrollDownButton.Position = UDim2.new(0.5, -ScrollDownButton.Size.X.Offset / 2, 1, -ScrollDownButton.Size.Y.Offset - 3)
	ScrollDownButton.MouseButton1Click:connect(function()
		-- upvalues: ScrollingFrame (upval), XOffset (upval), Clamp (upval)
		if ScrollingFrame then
			ScrollingFrame.CanvasPosition = Vector2.new(ScrollingFrame.CanvasPosition.X, Clamp(0, ScrollingFrame.CanvasSize.Y.Offset - ScrollingFrame.AbsoluteWindowSize.Y, ScrollingFrame.CanvasPosition.Y + (XOffset + 5)))
		end
	end)
	ScrollingFrame.Changed:connect(function(p12)
		-- upvalues: ScrollingFrame (upval), ScrollUpButton (upval), ScrollDownButton (upval)
		if not ScrollingFrame then return end
		if p12 == "AbsoluteWindowSize" or p12 == "CanvasPosition" or p12 == "CanvasSize" then
			local IsYBelow = ScrollingFrame.CanvasPosition.Y < ScrollingFrame.CanvasSize.Y.Offset - ScrollingFrame.AbsoluteWindowSize.Y
			ScrollUpButton.Visible = ScrollingFrame.CanvasPosition.Y ~= 0
			ScrollDownButton.Visible = IsYBelow
		end
	end)
	UpdateBackpackLayout()
	local Frame5 = CreateFunction("Frame")({
		Name = "GamepadHintsFrame",
		BackgroundTransparency = 1,
		Visible = false,
		Size = UDim2.new(0, Frame1.Size.X.Offset, 0, if NoFFlagResponsiveUnitsDeprecateTenFoot then 95 else 60),
		Parent = Frame
	})
	
	local function addGamepadHint(Str, Str1, Text)
		-- upvalues: CreateFunction (upval), Frame5 (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (upval)
		local Parent = CreateFunction("Frame")({
			Name = "HintFrame",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, -5),
			Position = UDim2.new(0, 0, 0, 0),
			Parent = Frame5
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
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
		UITextSizeConstraint.Parent = Label
		UITextSizeConstraint.MaxTextSize = Label.TextSize
	end
	
	local function resizeGamepadHintsFrame()
		-- upvalues: Frame1 (upval), Frame2 (upval), Frame5 (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (upval)
		if not Frame1 or not Frame2 then return end
		Frame5.Size = UDim2.new(Frame1.Size.X.Scale, Frame1.Size.X.Offset, 0, if NoFFlagResponsiveUnitsDeprecateTenFoot then 95 else 60)
		Frame5.Position = UDim2.new(Frame1.Position.X.Scale, Frame1.Position.X.Offset, Frame2.Position.Y.Scale, Frame2.Position.Y.Offset - Frame5.Size.Y.Offset)
		local NewOffset = 0
		local Children = Frame5:GetChildren()
		
		for i = 1, #Children do
			Children[i].Size = UDim2.new(1, 0, 1, -5)
			Children[i].Position = UDim2.new(0, 0, 0, 0)
			NewOffset += Children[i].HintText.Position.X.Offset + Children[i].HintText.TextBounds.X
		end
		local XRatio = (Frame5.AbsoluteSize.X - NewOffset) / (#Children - 1)
		
		for i = 1, #Children do
			Children[i].Position = i == 1 and UDim2.new(0, 0, 0, 0) or UDim2.new(0, Children[i - 1].Position.X.Offset + Children[i - 1].Size.X.Offset + XRatio, 0, 0)
			Children[i].Size = UDim2.new(0, Children[i].HintText.Position.X.Offset + Children[i].HintText.TextBounds.X, 1, -5)
		end
	end
	
	addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonX.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonX@2x.png", "Remove From Hotbar")
	addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonA@2x.png", "Select/Swap")
	addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonB@2x.png", "Close Backpack")
	local Frame6 = NewGui("Frame", "Search")
	Frame6.BackgroundColor3 = _Color3_5
	Frame6.BackgroundTransparency = ScaledPreferredTransparency2
	Frame6.Size = UDim2.new(0, 190, 0, 30)
	Frame6.Position = UDim2.new(1, -Frame6.Size.X.Offset - 5, 0, 5)
	Frame6.Parent = Frame2
	local TextBox = NewGui("TextBox", "TextBox")
	TextBox.Text = InGameUnknownNamespaceBackpackSearch
	TextBox.ClearTextOnFocus = false
	TextBox.FontSize = Enum.FontSize.Size24
	TextBox.TextXAlignment = Enum.TextXAlignment.Left
	TextBox.Size = Frame6.Size - UDim2.new(0, 0, 0, 0)
	TextBox.Position = UDim2.new(0, 0, 0, 0)
	TextBox.Parent = Frame6
	local TextButton1 = NewGui("TextButton", "X")
	TextButton1.Text = "x"
	TextButton1.TextColor3 = _Color3_2
	TextButton1.FontSize = Enum.FontSize.Size24
	TextButton1.TextYAlignment = Enum.TextYAlignment.Bottom
	TextButton1.BackgroundColor3 = _Color3_5
	TextButton1.BackgroundTransparency = 0
	TextButton1.Size = UDim2.new(0, Frame6.Size.Y.Offset - 10, 0, Frame6.Size.Y.Offset - 10)
	TextButton1.Position = UDim2.new(1, -TextButton1.Size.X.Offset - 10, 0.5, -TextButton1.Size.Y.Offset / 2)
	TextButton1.ZIndex = 0
	TextButton1.Visible = false
	TextButton1.BorderSizePixel = 0
	TextButton1.Parent = Frame6
	
	local function search()
		-- upvalues: TextBox (copy), NumberOfHotbarSlots (upval), List (upval), Frame2 (upval), Flag4 (upval), Frame3 (upval), ScrollingFrame (upval), UpdateScrollingFrameCanvasSize (upval), TextButton1 (copy)
		local T = {}
		
		for Text in TextBox.Text:gmatch("%S+") do
			T[Text:lower()] = true
		end
		local List1 = {}
		
		for i = NumberOfHotbarSlots + 1, #List do
			local Item = List[i]
			table.insert(List1, { Item, (Item:CheckTerms(T)) })
			Item.Frame.Visible = false
			Item.Frame.Parent = Frame2
		end
		table.sort(List1, function(Entry1, Entry): boolean
			return Entry[2] < Entry1[2]
		end)
		Flag4 = true
		local Count = 0
		
		for _, Value in ipairs(List1) do
			local v10 = Value[1]
			
			if Value[2] > 0 then
				v10.Frame.Visible = true
				v10.Frame.Parent = Frame3
				v10.Frame.LayoutOrder = NumberOfHotbarSlots + Count
				Count += 1
			end
		end
		if ScrollingFrame then
			ScrollingFrame.CanvasPosition = Vector2.new(0, 0)
		end
		UpdateScrollingFrameCanvasSize()
		TextButton1.ZIndex = 3
	end
	
	local function clearResults()
		-- upvalues: TextButton1 (copy), Flag4 (upval), NumberOfHotbarSlots (upval), List (upval), Frame3 (upval), UpdateScrollingFrameCanvasSize (upval)
		if TextButton1.ZIndex > 0 then
			Flag4 = false
			
			for i = NumberOfHotbarSlots + 1, #List do
				local Item = List[i]
				Item.Frame.LayoutOrder = Item.Index
				Item.Frame.Parent = Frame3
				Item.Frame.Visible = true
			end
			TextButton1.ZIndex = 0
		end
		UpdateScrollingFrameCanvasSize()
	end
	
	local function reset() --[[ Line: 1874 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: clearResults (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (upval)
		clearResults()
		TextBox.Text = InGameUnknownNamespaceBackpackSearch
	end
	
	local function onChanged(p12)
		-- upvalues: TextBox (copy), clearResults (copy), InGameUnknownNamespaceBackpackSearch (upval), search (copy), TextButton1 (copy)
		if p12 == "Text" then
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
		-- upvalues: search (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (upval)
		if EnterPressed then
			search()
			
			return
		end
		if TextBox.Text == "" then
			TextBox.Text = InGameUnknownNamespaceBackpackSearch
		end
	end
	
	TextBox.Focused:connect(function()
		-- upvalues: TextBox (copy), InGameUnknownNamespaceBackpackSearch (upval)
		if TextBox.Text == InGameUnknownNamespaceBackpackSearch then
			TextBox.Text = ""
		end
	end)
	TextButton1.MouseButton1Click:connect(reset)
	TextBox.Changed:connect(onChanged)
	TextBox.FocusLost:connect(focusLost)
	table.insert(List3, Module.StateChanged.Event:connect(function(Modal)
		-- upvalues: TextButton1 (copy), clearResults (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (upval), reset (copy)
		TextButton1.Modal = Modal
		
		if not Modal then
			reset()
		end
	end))
	
	Tbl1[Enum.KeyCode.Escape.Value] = function(p12)
		-- upvalues: clearResults (copy), TextBox (copy), InGameUnknownNamespaceBackpackSearch (upval), Frame2 (upval), Module (upval), reset (copy)
		if p12 then
			reset()
			
			return
		end
		if Frame2 and Frame2.Visible then
			Module.OpenClose()
		end
	end
	
	table.insert(List3, UserInputService.LastInputTypeChanged:connect(function(LastInputType)
		-- upvalues: VRService (upval), Frame6 (copy)
		if LastInputType == Enum.UserInputType.Gamepad1 and not VRService.VREnabled then
			Frame6.Visible = false
		else
			Frame6.Visible = true
		end
	end))
	
	local function v253(_, InputState, _)
		-- upvalues: GuiService (upval), NumberOfHotbarSlots (upval), List (upval)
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
		-- upvalues: Frame2 (upval), Tbl2 (upval), AdjustHotbarFrames (upval), Frame1 (upval), NumberOfHotbarSlots (upval), List (upval), Flag5 (upval), Set (upval), UserInputService (upval), resizeGamepadHintsFrame (copy), Frame5 (copy), ContextActionService (upval), v253 (copy), Module (upval)
		if not Frame2 then return end
		if not next(Tbl2) then
			Frame2.Visible = not Frame2.Visible
			local Visible = Frame2.Visible
			AdjustHotbarFrames()
			Frame1.Active = not Frame1.Active
			
			for i = 1, NumberOfHotbarSlots do
				List[i]:SetClickability(not Visible)
			end
		end
		if Frame2.Visible then
			if Flag5 then
				if Set[UserInputService:GetLastInputType()] then
					resizeGamepadHintsFrame()
					Frame5.Visible = true
				end
				enableGamepadInventoryControl()
			end
		else
			if Flag5 then
				Frame5.Visible = false
			end
			disableGamepadInventoryControl()
		end
		if Frame2.Visible then
			ContextActionService:BindAction("RBXRemoveSlot", v253, false, Enum.KeyCode.ButtonX)
		else
			ContextActionService:UnbindAction("RBXRemoveSlot")
		end
		Module.IsOpen = Frame2.Visible
		Module.StateChanged:Fire(Frame2.Visible)
	end
	
	Tbl1[Value] = function()
		-- upvalues: GuiService (upval), openClose (copy)
		if not GuiService.MenuIsOpen then
			openClose()
		end
	end
	
	Module.OpenClose = openClose
	while not LocalPlayer do
		wait()
		LocalPlayer = Players.LocalPlayer
	end
	table.insert(List3, LocalPlayer.CharacterAdded:connect(OnCharacterAdded))
	
	if LocalPlayer.Character then
		OnCharacterAdded(LocalPlayer.Character)
	end
	for i = 0, 9 do
		table.insert(List1, (tostring(i)))
	end
	table.insert(List1, "`")
	table.insert(List3, UserInputService.InputBegan:connect(OnInputBegan))
	table.insert(List3, UserInputService.TextBoxFocused:connect(function()
		-- upvalues: Flag3 (upval)
		Flag3 = true
	end))
	table.insert(List3, UserInputService.TextBoxFocusReleased:connect(function()
		-- upvalues: Flag3 (upval)
		Flag3 = false
	end))
	
	Tbl1[Value2] = function()
		-- upvalues: HopperBin (upval), Humanoid (upval), Tbl (upval)
		if HopperBin and Humanoid then
			Humanoid:UnequipTools()
			
			if HopperBin then
				HopperBin:ToggleSelect()
				Tbl[HopperBin]:UpdateEquipView()
				HopperBin = nil
			end
		end
	end
	
	table.insert(List3, UserInputService.Changed:connect(OnUISChanged))
	local NoVREnabled: boolean = UserInputService.KeyboardEnabled and not VRService.VREnabled
	for i = 1, NumberOfHotbarSlots do
		List[i]:TurnNumber(NoVREnabled)
	end
	if UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
		gamepadConnected()
	end
	table.insert(List3, UserInputService.GamepadConnected:connect(function(GamepadNum)
		if GamepadNum == Enum.UserInputType.Gamepad1 then
			gamepadConnected()
		end
	end))
	table.insert(List3, UserInputService.GamepadDisconnected:connect(function(GamepadNum)
		if GamepadNum == Enum.UserInputType.Gamepad1 then
			gamepadDisconnected()
		end
	end))
	
	if EnableHotbarHide then
		table.insert(List3, SettingsShowSignal:connect(function(p12)
			-- upvalues: Module (upval), AdjustHotbarFrames (upval)
			if not p12 then
				AdjustHotbarFrames(false)
			elseif Module.IsHotbarVisible then
				AdjustHotbarFrames(true)
			end
		end))
	end
	table.insert(List3, GuiService.MenuOpened:Connect(function()
		-- upvalues: Module (upval), IsInExperienceUIVREnabled (upval), InExperienceUIVRIXP (upval), VRService (upval)
		if Module.IsOpen and (not IsInExperienceUIVREnabled or InExperienceUIVRIXP:isMovePanelToCenter() or not VRService.VREnabled) then
			Module.OpenClose()
		end
	end))
	table.insert(List3, InExperienceAppChatModalModule.default.visibilitySignal.Event:Connect(function(p12)
		-- upvalues: Module (upval)
		if p12 and Module.IsOpen then
			Module.OpenClose()
		end
	end))
	table.insert(List3, UserGameSettings:GetPropertyChangedSignal("PreferredTransparency"):connect(function()
		-- upvalues: UserGameSettings (upval), ScaledPreferredTransparency (upval), Frame2 (upval), ScaledPreferredTransparency1 (upval), List (upval), ScaledPreferredTransparency2 (upval), Frame6 (copy)
		local PreferredTransparency: number = UserGameSettings.PreferredTransparency
		ScaledPreferredTransparency = 0.5 * UserGameSettings.PreferredTransparency
		
		if Frame2 then
			Frame2.BackgroundTransparency = ScaledPreferredTransparency
		end
		ScaledPreferredTransparency1 = 0.5 * PreferredTransparency
		
		for _, Value in ipairs(List) do
			Value.Frame.BackgroundTransparency = ScaledPreferredTransparency1
		end
		ScaledPreferredTransparency2 = 0.15 * UserGameSettings.PreferredTransparency
		Frame6.BackgroundTransparency = ScaledPreferredTransparency2
	end))
end

function Module.destroyGui()
	-- upvalues: List3 (copy), List2 (ref), ContextActionService (copy), List (copy), Tbl (copy), Tbl1 (copy), Tbl2 (copy), List1 (copy), Frame (ref), Frame1 (ref), ImageButton (ref), CloseInventory (ref), Frame2 (ref), TextButton (ref), ScrollingFrame (ref), Frame3 (ref), GridLayout (ref), ScrollUpButton (ref), ScrollDownButton (ref), Parent1 (ref), Humanoid (ref), Backpack (ref), v2 (ref), Count (ref), HopperBin (ref), Flag1 (ref), Flag2 (ref), Flag3 (ref), Flag4 (ref), Flag5 (ref), Flag (ref), CurrentTime (ref), v3 (ref), Module (copy)
	for _, Value in pairs(List3) do
		Value:disconnect()
	end
	table.clear(List3)
	
	for _, Value1 in pairs(List2) do
		Value1:disconnect()
	end
	table.clear(List2)
	ContextActionService:UnbindAction("RBXHotbarEquip")
	ContextActionService:UnbindAction("RBXRemoveSlot")
	unbindAllGamepadEquipActions()
	
	for i = #List, 1, -1 do
		local Item = List[i]
		
		if Item.Tool then
			Item:Clear()
		end
	end
	table.clear(List)
	table.clear(Tbl)
	table.clear(Tbl1)
	table.clear(Tbl2)
	table.clear(List1)
	
	if Frame then
		Frame:Destroy()
		Frame = nil
	end
	Frame1 = nil
	ImageButton = nil
	CloseInventory = nil
	Frame2 = nil
	TextButton = nil
	ScrollingFrame = nil
	Frame3 = nil
	GridLayout = nil
	ScrollUpButton = nil
	ScrollDownButton = nil
	Parent1 = nil
	Humanoid = nil
	Backpack = nil
	v2 = nil
	Count = 0
	HopperBin = nil
	Flag1 = false
	Flag2 = false
	Flag3 = false
	Flag4 = false
	Flag5 = false
	Flag = false
	CurrentTime = 0
	v3 = nil
	Module.OpenClose = nil
	Module.IsOpen = false
	Module.IsHotbarVisible = false
end

function Module:TopbarEnabledChanged(TopBarCoreGuiEnabled)
	-- upvalues: v1 (ref), setBackpackEnabled (copy), StarterGui (copy)
	v1 = TopBarCoreGuiEnabled
	setBackpackEnabled(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack))
end

if FFlagTopBarSignalizeSetCores then
	Module.disposeEffect = SignalsModule.createEffect(function(p12)
		-- upvalues: InExperienceTopBarModule (copy), Module (copy)
		local GetTopBarStoreFunction = InExperienceTopBarModule.Stores.GetTopBarStore
		
		if GetTopBarStoreFunction then
			Module:TopbarEnabledChanged(GetTopBarStoreFunction(p12).getTopBarCoreGuiEnabled(p12))
		end
	end)
end
local Features = SystemModule.Features
local Lifecycle = Features.registerLifecycle(Features.FeatureName.Backpack, {
	defaultVisible = false,
	coreGuiType = Enum.CoreGuiType.Backpack
}).lifecycle
Lifecycle:onEnabledChanged(function(p12)
	-- upvalues: Module (copy), setBackpackEnabled (copy)
	if p12 then
		Module.createGui()
	else
		Module.destroyGui()
	end
	setBackpackEnabled(p12)
end)
Lifecycle:onVisibilityChanged(function(IsOpen)
	-- upvalues: Module (copy)
	if Module.OpenClose and Module.IsOpen ~= IsOpen then
		Module.OpenClose()
	end
	return Module.IsOpen
end)
Module.StateChanged.Event:connect(function(p12)
	-- upvalues: Lifecycle (copy)
	if Lifecycle then
		Lifecycle.setVisible(p12)
	end
end)

return Module