-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 84.0ms ]]

local ThemeModule = require(script.Parent.Theme)
local SelectedColor = ThemeModule.color("SELECTED_COLOR", Color3.fromRGB(0, 162, 255))
local NonSelectedColor = ThemeModule.color("NON_SELECTED_COLOR", Color3.fromRGB(78, 84, 96))
local ArrowColor = ThemeModule.color("ARROW_COLOR", Color3.fromRGB(204, 204, 204))
local ArrowColorHover = ThemeModule.color("ARROW_COLOR_HOVER", Color3.fromRGB(255, 255, 255))
local ArrowColorInactive = ThemeModule.color("ARROW_COLOR_INACTIVE", Color3.fromRGB(150, 150, 150))
local _UDim = UDim.new(0, 14)
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
local ContextActionService = game:GetService("ContextActionService")
local VRService = game:GetService("VRService")
local Workspace = game:GetService("Workspace")
local CorePackages = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RepositionDropDownScrim = game:DefineFastFlag("RepositionDropDownScrim", false)
local FFlagEnablePioneerIGMAccountSectionModule = require(RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMAccountSection)
local FFlagAddFromUserToIndexChangedModule = require(RobloxGui.Modules.Settings.Flags.FFlagAddFromUserToIndexChanged)
local FFlagUIScaleEngineOptions = require(CorePackages.Workspace.Packages.SharedFlags).FFlagUIScaleEngineOptions
local FFlagUIScaleSliderImprovementsModule = require(RobloxGui.Modules.Settings.Flags.FFlagUIScaleSliderImprovements)
local Chrome = RobloxGui.Modules.Chrome
local ServiceModule = if require(CorePackages.Workspace.Packages.Chrome).Enabled() then require(Chrome.Service) else nil
local SignalsModule = require(CorePackages.Packages.Signals)
local ResponsiveModule = require(CorePackages.Workspace.Packages.Responsive)
local FFlagHideShortcutsWhileIemDropdownActive = require(Chrome.Flags).FFlagHideShortcutsWhileIemDropdownActive
local EnablePreferredTextSizeAccessGuiServiceEngineFeature = game:GetEngineFeature("EnablePreferredTextSizeAccessGuiService")
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local IncreaseLegacyPeopleRowButtonSize = game:DefineFastFlag("IncreaseLegacyPeopleRowButtonSize", false)
local ShouldSelectorArrowStepModule = require(RobloxGui.Modules.Settings.shouldSelectorArrowStep)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local CorePackages1 = game:GetService("CorePackages")
local AppCommonLibModule = require(CorePackages1.Workspace.Packages.AppCommonLib)
local Signal = AppCommonLibModule.Signal
local CreateFunction = AppCommonLibModule.Create
local BuilderIconsModule = require(CorePackages1.Packages.BuilderIcons)
local Migration = BuilderIconsModule.Migration
local FFlagResponsiveUnitsDeprecateTenFoot = require(CorePackages1.Workspace.Packages.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local NoFFlagResponsiveUnitsDeprecateTenFoot: boolean = require(RobloxGui.Modules:WaitForChild("TenFootInterface")):IsEnabled() and not FFlagResponsiveUnitsDeprecateTenFoot
local Computed = SignalsModule.createComputed(function(p1): boolean
	-- upvalues: ResponsiveModule (copy)
	return ResponsiveModule.GetInputModeStore(p1).getLastInputType(p1) == ResponsiveModule.Input.Touch
end)
local Computed1 = SignalsModule.createComputed(function(p1): boolean
	-- upvalues: ResponsiveModule (copy)
	return ResponsiveModule.GetInputModeStore(p1).getLastInputType(p1) == ResponsiveModule.Input.Pointer
end)
local T = {}
setmetatable(T, { __mode = "k" })
local SelectionImageObject = CreateFunction("ImageLabel")({ Image = "", BackgroundTransparency = 1 })

function clamp(A: number, B: number, C: number): number
	return (math.max(A, (math.min(B, C))))
end

local function Linear(p1, p2, p3, p4)
	return if p4 <= p1 then p2 + p3 else p3 * p1 / p4 + p2
end

local function EaseOutQuad(p1, p2, p3, p4)
	if p4 <= p1 then
		return p2 + p3
	else
		local A = p1 / p4
		
		return p2 - p3 * A * (A - 2)
	end
end

local function EaseInOutQuad(p1, p2: number, p3: number, p4): number
	if p4 <= p1 then
		return p2 + p3
	else
		local A = p1 / p4
		
		return if A < 0.5 then 2 * p3 * A * A + p2 else p2 + p3 * (2 * (2 - A) * A - 1)
	end
end

function PropertyTweener(p1, Key, p2, p3, p4, Callback, Callback1)
	-- upvalues: RunService (copy)
	local Data = { StartTime = tick() }
	Data.EndTime = Data.StartTime + p4
	Data.Cancelled = false
	local Flag = false
	local ClampResult = 0
	
	local function finalize() --[[ Line: 156 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p1 (copy), Key (copy), Callback (copy), p2 (copy), p3 (copy), Flag (ref), ClampResult (ref), Callback1 (copy)
		if p1 then
			p1[Key] = Callback(1, p2, p3 - p2, 1)
		end
		Flag = true
		ClampResult = 1
		
		if Callback1 then
			Callback1()
		end
	end
	
	p1[Key] = Callback(0, p2, p3 - p2, p4)
	coroutine.wrap(function()
		-- upvalues: Data (copy), p1 (copy), Key (copy), Callback (copy), p2 (copy), p3 (copy), p4 (copy), ClampResult (ref), RunService (upval), Flag (ref), Callback1 (copy), finalize (copy)
		local CurrentTime = tick()
		while CurrentTime < Data.EndTime and p1 do
			if Data.Cancelled then return end
			p1[Key] = Callback(CurrentTime - Data.StartTime, p2, p3 - p2, p4)
			ClampResult = clamp(0, 1, (CurrentTime - Data.StartTime) / p4)
			RunService.RenderStepped:Wait()
			CurrentTime = tick()
		end
		if Data.Cancelled == false and p1 then
			finalize()
		end
	end)()
	
	function Data:GetFinal()
		-- upvalues: p3 (copy)
		return p3
	end
	
	function Data:GetPercentComplete()
		-- upvalues: ClampResult (ref)
		return ClampResult
	end
	
	function Data:IsFinished()
		-- upvalues: Flag (ref)
		return Flag
	end
	
	function Data.Finish(p5)
		-- upvalues: Flag (ref), p1 (copy), Key (copy), Callback (copy), p2 (copy), p3 (copy), ClampResult (ref), Callback1 (copy), finalize (copy)
		if not Flag then
			p5:Cancel()
			finalize()
		end
	end
	
	function Data:Cancel()
		-- upvalues: Data (copy)
		Data.Cancelled = true
	end
	
	return Data
end

local function isTouchInput(): boolean --[[ Line: 211 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function CreateSignal()
	local BindableEvent = Instance.new("BindableEvent")
	local List = nil
	local Selected = nil
	
	return {
		fire = function(_, ...)
			-- upvalues: List (ref), Selected (ref), BindableEvent (copy)
			List = { ... }
			Selected = select("#", ...)
			BindableEvent:Fire()
		end,
		connect = function(_, Callback)
			-- upvalues: BindableEvent (copy), List (ref), Selected (ref)
			if not Callback then
				error("connect(nil)", 2)
			end
			return BindableEvent.Event:Connect(function()
				-- upvalues: Callback (copy), List (upval), Selected (upval)
				Callback(unpack(List, 1, Selected))
			end)
		end,
		wait = function(_)
			-- upvalues: BindableEvent (copy), List (ref), Selected (ref)
			BindableEvent.Event:wait()
			
			if not List then
				error("Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")
			end
			return unpack(List, 1, Selected)
		end
	}
end

local function getViewportSize()
	-- upvalues: GuiService (copy)
	if _G.__TESTEZ_RUNNING_TEST__ then
		return Vector2.new(1024, 1024)
	else
		return GuiService:GetHardwareSafeViewport()
	end
end

local function isSmallTouchScreen(): boolean --[[ Line: 260 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy), UserInputService (copy)
	local _Vector2 = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	
	return UserInputService.TouchEnabled and (_Vector2.Y < 500 or _Vector2.X < 700)
end

local function isPortrait(): boolean --[[ Line: 265 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	local _Vector2 = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	
	return _Vector2.X < _Vector2.Y
end

local function isTenFootInterface()
	-- upvalues: NoFFlagResponsiveUnitsDeprecateTenFoot (copy)
	return NoFFlagResponsiveUnitsDeprecateTenFoot
end

local function usesSelectedObject() --[[ Line: 274 | Recovered 22 calls inlined by the compiler ]]
	-- upvalues: VRService (copy), UserInputService (copy)
	return not VRService.VREnabled and (UserInputService.PreferredInput ~= Enum.PreferredInput.Touch or UserInputService.GamepadEnabled)
end

local function addHoverState(Parent: Frame, Image, Callback: (any) -> (), Callback1)
	local function onNormalButtonStateCallback()
		-- upvalues: Parent (copy), Callback (copy), Image (copy)
		if Parent.Active then
			Callback(Image)
		end
	end
	
	local function onHoverButtonStateCallback()
		-- upvalues: Parent (copy), Callback1 (copy), Image (copy)
		if Parent.Active then
			Callback1(Image)
		end
	end
	
	Parent.MouseEnter:Connect(onHoverButtonStateCallback)
	Parent.SelectionGained:Connect(onHoverButtonStateCallback)
	Parent.MouseLeave:Connect(onNormalButtonStateCallback)
	Parent.SelectionLost:Connect(onNormalButtonStateCallback)
	Callback(Image)
end

local function addOnResizedCallback(Key, Callback: (any, any) -> ())
	-- upvalues: T (copy), GuiService (copy), isPortrait (copy)
	T[Key] = Callback
	local _Vector2 = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	Callback(_Vector2, isPortrait())
end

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

local function MakeDefaultButton(Text, Size, Callback, p5, HubRef, p6)
	-- upvalues: CreateFunction (copy), ThemeModule (copy), Set (copy), UserInputService (copy), GuiService (copy), VRService (copy), isTouchInput (copy)
	local SelectionImageObject = CreateFunction("ImageLabel")({ Image = "", BackgroundTransparency = 1 })
	local Parent = nil
	local Str = "DefaultButtonStroke"
	local Str1 = "DefaultButton"
	
	if Text == "DropDownFrame" then
		Str = "ControlInputStroke"
		Str1 = "ControlInputBackground"
	end
	if p6 == "ImageButton" then
		Str1 = "ImageButton"
	end
	Parent = CreateFunction("ImageButton")({
		AutoButtonColor = false,
		ZIndex = 2,
		Name = Text .. "Button",
		BackgroundColor3 = ThemeModule.color(Str1),
		BackgroundTransparency = ThemeModule.transparency(Str1),
		Size = Size,
		SelectionImageObject = SelectionImageObject
	})
	CreateFunction("UICorner")({
		CornerRadius = ThemeModule.DefaultCornerRadius,
		Parent = Parent
	})
	local v1 = CreateFunction("UIStroke")({
		Name = "Border",
		Color = ThemeModule.color(Str),
		Transparency = ThemeModule.transparency(Str),
		Thickness = ThemeModule.DefaultStokeThickness,
		Parent = Parent
	})
	local _ = CreateFunction("BoolValue")({ Name = "Enabled", Value = true, Parent = Parent })
	
	if Callback then
		Parent.MouseButton1Click:Connect(function()
			-- upvalues: Callback (copy), Set (upval), UserInputService (upval)
			Callback(Set[UserInputService:GetLastInputType()] or false)
		end)
	else
		if v1 then
			v1.Enabled = false
		end
		Parent.Selectable = false
	end
	local function isPointerInput(Input): boolean --[[ Line: 380 | Recovered 2 calls inlined by the compiler ]]
		return Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch
	end
	
	local RowRef = nil
	
	local function setRowRef(Value)
		-- upvalues: RowRef (ref)
		RowRef = Value
	end
	
	local function selectButton()
		-- upvalues: HubRef (copy), p5 (copy), Parent (ref), ThemeModule (upval), RowRef (ref)
		local HubRef1 = HubRef
		
		if HubRef1 == nil and p5 then
			HubRef1 = p5.HubRef
		end
		if HubRef1 and HubRef1.Active or HubRef1 == nil then
			Parent.BackgroundColor3 = ThemeModule.color("DefaultButtonHover")
			Parent.BackgroundTransparency = ThemeModule.transparency("DefaultButtonHover")
			local RowRef1 = if RowRef then RowRef else Parent
			
			if HubRef1 then
				HubRef1:ScrollToFrame(RowRef1)
			end
		end
	end
	
	local function deselectButton() --[[ Line: 412 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Parent (ref), ThemeModule (upval), Str1 (ref)
		Parent.BackgroundColor3 = ThemeModule.color(Str1)
		Parent.BackgroundTransparency = ThemeModule.transparency(Str1)
	end
	
	Parent.InputBegan:Connect(function(Input)
		-- upvalues: Parent (ref), selectButton (copy), isPointerInput (copy)
		if Parent.Selectable and isPointerInput(Input) then
			selectButton()
		end
	end)
	Parent.InputEnded:Connect(function(Input)
		-- upvalues: Parent (ref), GuiService (upval), ThemeModule (upval), Str1 (ref), deselectButton (copy), isPointerInput (copy)
		if Parent.Selectable and GuiService.SelectedCoreObject ~= Parent and isPointerInput(Input) then
			deselectButton()
		end
	end)
	Parent.SelectionGained:Connect(function()
		-- upvalues: selectButton (copy)
		selectButton()
	end)
	Parent.SelectionLost:Connect(function()
		-- upvalues: Parent (ref), ThemeModule (upval), Str1 (ref), deselectButton (copy)
		deselectButton()
	end)
	local _ = GuiService.Changed:Connect(function(p7)
		-- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), Parent (ref), ThemeModule (upval), Str1 (ref), selectButton (copy), deselectButton (copy), isTouchInput (upval)
		if p7 ~= "SelectedCoreObject" then return end
		if VRService.VREnabled or isTouchInput() and not UserInputService.GamepadEnabled then return end
		if GuiService.SelectedCoreObject == nil or GuiService.SelectedCoreObject ~= Parent then
			deselectButton()
			
			return
		end
		if Parent.Selectable then
			selectButton()
		end
	end)
	
	return Parent, setRowRef
end

local function MakeButton(Text, Text1, Size, FunctionToBind, p5, PluginToolbarButton)
	-- upvalues: MakeDefaultButton (copy), CreateFunction (copy), ThemeModule (copy), GuiService (copy), UserInputService (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), EnablePreferredTextSizeAccessGuiServiceEngineFeature (copy), isSmallTouchScreen (copy)
	local DefaultButton, DefaultButton2 = MakeDefaultButton(Text, Size, FunctionToBind, p5, PluginToolbarButton)
	local Label = CreateFunction("TextLabel")({
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		TextScaled = false,
		TextWrapped = true,
		ZIndex = 2,
		Name = Text .. "TextLabel",
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0, 0, 0, 0),
		TextColor3 = ThemeModule.color("WhiteButtonText", Color3.fromRGB(255, 255, 255)),
		TextTransparency = ThemeModule.transparency("WhiteButtonText", 0),
		TextYAlignment = Enum.TextYAlignment.Center,
		Font = ThemeModule.font(Enum.Font.SourceSansBold, "Button"),
		TextSize = ThemeModule.textSize(24, "Button"),
		Text = Text1,
		Parent = DefaultButton
	})
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint", Label)
	
	if isSmallTouchScreen() then
		Label.TextSize = ThemeModule.textSize(18)
	elseif NoFFlagResponsiveUnitsDeprecateTenFoot and (Text ~= "FriendStatus" and Text ~= "BlockButton") then
		Label.TextSize = ThemeModule.textSize(36)
	end
	if EnablePreferredTextSizeAccessGuiServiceEngineFeature then
		local ScaledValue = (GuiService.PreferredTextSize.Value - 1) * 3
		UITextSizeConstraint.MaxTextSize = Label.TextSize + ScaledValue
		local TextSize = Label.TextSize
		GuiService:GetPropertyChangedSignal("PreferredTextSize"):Connect(function()
			-- upvalues: ScaledValue (ref), GuiService (upval), UITextSizeConstraint (copy), TextSize (copy)
			ScaledValue = (GuiService.PreferredTextSize.Value - 1) * 3
			UITextSizeConstraint.MaxTextSize = TextSize + ScaledValue
		end)
	else
		UITextSizeConstraint.MaxTextSize = Label.TextSize
	end
	return DefaultButton, Label, DefaultButton2
end

local function MakeImageButton(Text1, Text, Size, Size1, p5, p6, p7, p8: string)
	-- upvalues: MakeDefaultButton (copy), Migration (copy), ThemeModule (copy), CreateFunction (copy), IncreaseLegacyPeopleRowButtonSize (copy), BuilderIconsModule (copy)
	if not p8 then
		p8 = "ImageButton"
	end
	local DefaultButton, DefaultButton2 = MakeDefaultButton(Text1, Size, p5, p6, p7, p8)
	local ImageRectOffset = nil
	local ImageRectSize = nil
	local UibloxEntry = Migration.uiblox[Text] or Migration.luaApps[Text]
	
	if not string.match(Text, "^rbxasset://") then
		Text = ThemeModule.Images[Text]
	end
	if typeof(Text) == "table" then
		ImageRectOffset = Text.ImageRectOffset
		ImageRectSize = Text.ImageRectSize
		Text = Text.Image
	end
	local v1 = if UibloxEntry then CreateFunction("TextLabel")({
		BackgroundTransparency = 1,
		ZIndex = 2,
		Name = Text1 .. "TextLabel",
		Size = Size1,
		TextSize = if IncreaseLegacyPeopleRowButtonSize then Size1.Y.Offset * 0.8571428571428571 else Size1.Y.Offset * 2 / 3,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		TextColor3 = Color3.new(1, 1, 1),
		Text = UibloxEntry.name,
		FontFace = BuilderIconsModule.Font[UibloxEntry.variant],
		Parent = DefaultButton
	}) else CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2,
		Name = Text1 .. "ImageLabel",
		Size = Size1,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Image = Text,
		ImageRectOffset = ImageRectOffset,
		ImageRectSize = ImageRectSize,
		Parent = DefaultButton
	})
	
	if p8 == "ImageButton" then
		DefaultButton.Border.Thickness = 0
		DefaultButton.Border.Transparency = 1
	end
	return DefaultButton, v1, DefaultButton2
end

local function AddButtonRow(p5, Text, p6, Vector, p7, p8)
	-- upvalues: MakeButton (copy), CreateFunction (copy)
	local Button, Button2, Button3 = MakeButton(Text, p6, Vector, p7, p5, p8)
	local Parent = CreateFunction("Frame")({
		BackgroundTransparency = 1,
		Name = Text .. "Row",
		Size = UDim2.new(1, 0, Vector.Y.Scale, Vector.Y.Offset),
		Parent = p5.Page
	})
	Button.Parent = Parent
	Button.AnchorPoint = Vector2.new(1, 0)
	Button.Position = UDim2.new(1, -20, 0, 0)
	
	return Parent, Button, Button2, Button3
end

local function MakeRoundedRectFocusState(p5, ActionName)
	-- upvalues: CreateFunction (copy), _UDim (copy), ThemeModule (copy), RunService (copy), UserGameSettings (copy)
	local Parent = CreateFunction("Frame")({
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 12, 1, 12),
		Position = UDim2.fromOffset(-6, -6)
	})
	CreateFunction("UICorner")({ CornerRadius = _UDim, Parent = Parent })
	local v1 = CreateFunction("UIGradient")({
		Rotation = 0,
		Color = ThemeModule.selectionCursor.GradientColorSequence,
		Transparency = ThemeModule.selectionCursor.GradientTransparencySequence,
		Parent = CreateFunction("UIStroke")({
			Transparency = 0,
			Thickness = 3,
			Color = ThemeModule.selectionCursor.AnimatedColor,
			Parent = Parent
		})
	})
	RunService:UnbindFromRenderStep(ActionName)
	RunService:BindToRenderStep(ActionName, Enum.RenderPriority.Last.Value, function()
		-- upvalues: v1 (copy), ThemeModule (upval), UserGameSettings (upval)
		local NewRotation = v1.Rotation + 2
		local GradientColorSequence = ThemeModule.selectionCursor.GradientColorSequence
		local GradientTransparencySequence = ThemeModule.selectionCursor.GradientTransparencySequence
		
		if UserGameSettings.ReducedMotion then
			local SineRatio = (math.sin((math.rad(NewRotation))) + 1) / 2
			GradientColorSequence = ColorSequence.new(GradientColorSequence.Keypoints[1].Value:lerp(GradientColorSequence.Keypoints[#GradientColorSequence.Keypoints].Value, SineRatio))
			local Value = GradientTransparencySequence.Keypoints[1].Value
			GradientTransparencySequence = NumberSequence.new(Value + (GradientTransparencySequence.Keypoints[#GradientTransparencySequence.Keypoints].Value - Value) * SineRatio)
		end
		v1.Rotation = NewRotation
		v1.Color = GradientColorSequence
		v1.Transparency = GradientTransparencySequence
	end)
	p5.AncestryChanged:Connect(function(_, NewParent)
		-- upvalues: RunService (upval), ActionName (copy)
		if not NewParent then
			RunService:UnbindFromRenderStep(ActionName)
		end
	end)
	p5.SelectionImageObject = Parent
end

local function CreateDropDown(p5, CurrentIndex, HubRef)
	-- upvalues: ThemeModule (copy), HttpService (copy), GuiService (copy), CreateFunction (copy), RepositionDropDownScrim (copy), CoreGui (copy), VRService (copy), IsInExperienceUIVREnabled (copy), CorePackages1 (copy), UserInputService (copy), ContextActionService (copy), FFlagHideShortcutsWhileIemDropdownActive (copy), ServiceModule (copy), RobloxTranslatorModule (copy), MakeButton (copy), usesSelectedObject (copy)
	local SelectionTextColorNormal = ThemeModule.color("SELECTION_TEXT_COLOR_NORMAL", Color3.fromRGB(178, 178, 178))
	local _Color3 = Color3.fromRGB(229, 229, 229)
	local SelectionTextColorHighlighted = ThemeModule.color("SELECTION_TEXT_COLOR_HIGHLIGHTED", Color3.fromRGB(255, 255, 255))
	local DropDownFrame = nil
	local Config = {
		CurrentIndex = nil,
		UpdateDropDownList = nil,
		DropDownFrame = nil,
		Selections = nil
	}
	Instance.new("BindableEvent").Name = "IndexChanged"
	
	if type(p5) == "table" then
		local IndexChanged = Instance.new("BindableEvent")
		IndexChanged.Name = "IndexChanged"
		local Interactable = true
		local Guid = HttpService:GenerateGUID(false)
		local Enabled = nil
		local v1 = p5
		local GuiInset, _ = GuiService:GetGuiInset()
		local Button = CreateFunction("ImageButton")({
			Name = "DropDownFullscreenFrame",
			BackgroundTransparency = 0.2,
			BorderSizePixel = 0,
			ZIndex = 10,
			Active = true,
			Visible = false,
			Selectable = false,
			AutoButtonColor = false,
			Size = UDim2.new(1, 0, 1, if RepositionDropDownScrim then GuiInset.Y else 0),
			Position = if RepositionDropDownScrim then UDim2.new(0, 0, 0, -GuiInset.Y) else nil,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			Parent = CoreGui.RobloxGui
		})
		
		local function onVREnabled(p6)
			-- upvalues: VRService (upval), IsInExperienceUIVREnabled (upval), CorePackages1 (upval), Button (copy), CoreGui (upval), Config (copy), v1 (ref)
			if p6 ~= "VREnabled" then return end
			if VRService.VREnabled then
				if IsInExperienceUIVREnabled then
					local VrSpatialUiModule = require(CorePackages1.Workspace.Packages.VrSpatialUi)
					Button.Parent = VrSpatialUiModule.UIManager.getInstance():getPanelObject(VrSpatialUiModule.Constants.PanelType.MoreMenu)
					Button.BackgroundTransparency = 0.2
				else
					Button.Parent = require(CorePackages1.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):GetGUI()
					Button.BackgroundTransparency = 1
				end
			else
				Button.Parent = CoreGui.RobloxGui
				Button.BackgroundTransparency = 0.2
			end
			if Config.UpdateDropDownList then
				Config:UpdateDropDownList(v1)
			end
		end
		
		VRService.Changed:Connect(onVREnabled)
		onVREnabled("VREnabled")
		local Parent = CreateFunction("ImageLabel")({
			Name = "DropDownSelectionFrame",
			Image = "",
			ZIndex = 10,
			ScaleType = Enum.ScaleType.Stretch,
			SliceCenter = Rect.new(8, 6, 46, 44),
			BackgroundTransparency = ThemeModule.transparency("DropdownListBg", 1),
			BackgroundColor3 = ThemeModule.color("DropdownListBg"),
			Size = UDim2.new(0.6, 0, 0.9, 0),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Parent = Button
		})
		CreateFunction("UICorner")({
			CornerRadius = ThemeModule.DefaultCornerRadius,
			Parent = Parent
		})
		local ScrollFrame = CreateFunction("ScrollingFrame")({
			Name = "DropDownScrollingFrame",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 10,
			Size = UDim2.new(1, -20, 1, -25),
			Position = UDim2.new(0, 10, 0, 10),
			ScrollBarThickness = ThemeModule.DefaultScrollBarThickness,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Parent = Parent
		})
		local Connection = nil
		local Flag = false
		
		local function Callback(p6, UserInputState)
			-- upvalues: Config (copy), Interactable (ref), HubRef (copy), Button (copy), VRService (upval), UserInputService (upval), GuiService (upval), DropDownFrame (ref), Connection (ref), ContextActionService (upval), Guid (copy), Enabled (ref), Flag (ref), IsInExperienceUIVREnabled (upval), CorePackages1 (upval), usesSelectedObject (upval)
			if p6 ~= nil and UserInputState ~= Enum.UserInputState.Begin then return end
			Config.DropDownFrame.Selectable = Interactable
			HubRef:SetActive(true)
			
			if Button.Visible and usesSelectedObject() then
				GuiService.SelectedCoreObject = DropDownFrame
			end
			Button.Visible = false
			
			if Connection then
				Connection:Disconnect()
			end
			ContextActionService:UnbindCoreAction(Guid .. "Action")
			ContextActionService:UnbindCoreAction(Guid .. "FreezeAction")
			Enabled.Value = Interactable
			Flag = false
			
			if VRService.VREnabled and not IsInExperienceUIVREnabled then
				require(CorePackages1.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetSubpanelDepth(Button, 0)
			end
		end
		
		local function FunctionToBind() end
		
		local FeatureSettingsHubLabelChooseOne = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.ChooseOne")
		Config.DropDownFrame = MakeButton("DropDownFrame", FeatureSettingsHubLabelChooseOne, UDim2.new(0.6, 0, 0, 40), function()
			-- upvalues: Interactable (ref), Config (copy), Flag (ref), Button (copy), VRService (upval), IsInExperienceUIVREnabled (upval), CorePackages1 (upval), DropDownFrame (ref), GuiService (upval), Connection (ref), SelectionTextColorHighlighted (copy), _Color3 (copy), SelectionTextColorNormal (copy), Callback (copy), FFlagHideShortcutsWhileIemDropdownActive (upval), ServiceModule (upval), ContextActionService (upval), Guid (copy), FunctionToBind (copy), HubRef (copy), Enabled (ref)
			if not Interactable then return end
			Config.DropDownFrame.Selectable = false
			Flag = true
			Button.Visible = true
			
			if VRService.VREnabled and not IsInExperienceUIVREnabled then
				require(CorePackages1.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetSubpanelDepth(Button, 0.5)
			end
			DropDownFrame = Config.DropDownFrame
			
			if Config.CurrentIndex and Config.CurrentIndex > 0 then
				GuiService.SelectedCoreObject = Config.Selections[Config.CurrentIndex]
			elseif #Config.Selections > 0 then
				GuiService.SelectedCoreObject = Config.Selections[1]
			end
			Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
				-- upvalues: Config (upval), GuiService (upval), SelectionTextColorHighlighted (upval), VRService (upval), _Color3 (upval), SelectionTextColorNormal (upval)
				for i = 1, #Config.Selections do
					if GuiService.SelectedCoreObject == Config.Selections[i] then
						Config.Selections[i].TextColor3 = SelectionTextColorHighlighted
					else
						Config.Selections[i].TextColor3 = VRService.VREnabled and _Color3 or SelectionTextColorNormal
					end
				end
			end)
			local Callback1: (any, any) -> () = Callback
			
			if FFlagHideShortcutsWhileIemDropdownActive then
				ServiceModule:setHideShortcutBar("InExperienceMenuDropdown", true)
				
				Callback1 = function(p6, p7)
					-- upvalues: Callback (upval), ServiceModule (upval)
					Callback(p6, p7)
					ServiceModule:setHideShortcutBar("InExperienceMenuDropdown", false)
				end
			end
			ContextActionService:BindCoreAction(Guid .. "FreezeAction", FunctionToBind, false, Enum.UserInputType.Keyboard, Enum.UserInputType.Gamepad1)
			ContextActionService:BindCoreAction(Guid .. "Action", Callback1, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
			HubRef:SetActive(false)
			Enabled.Value = false
		end, nil, HubRef)
		Config.DropDownFrame.Position = UDim2.new(1, 0, 0.5, 0)
		Config.DropDownFrame.AnchorPoint = Vector2.new(1, 0.5)
		Enabled = Config.DropDownFrame.Enabled
		local DropDownFrameTextLabel = Config.DropDownFrame.DropDownFrameTextLabel
		DropDownFrameTextLabel.Position = UDim2.new(0, 15, 0, 0)
		DropDownFrameTextLabel.Size = UDim2.new(1, -50, 1, 0)
		DropDownFrameTextLabel.ClipsDescendants = true
		DropDownFrameTextLabel.TextXAlignment = Enum.TextXAlignment.Left
		local DropDownImage = CreateFunction("ImageLabel")({
			Name = "DropDownImage",
			Image = "rbxasset://textures/ui/Settings/DropDown/DropDown.png",
			BackgroundTransparency = 1,
			ZIndex = 2,
			AnchorPoint = Vector2.new(1, 0.5),
			Size = UDim2.new(0, 15, 0, 10),
			Position = UDim2.new(1, -12, 0.5, 0),
			Parent = Config.DropDownFrame
		})
		Config.DropDownImage = DropDownImage
		
		local function setSelection(CurrentIndex)
			-- upvalues: Config (copy), DropDownFrameTextLabel (copy), IndexChanged (copy)
			local Flag = false
			
			for CurrentIndex1, Selection in pairs(Config.Selections) do
				if CurrentIndex1 == CurrentIndex then
					DropDownFrameTextLabel.Text = Selection.Text
					Config.CurrentIndex = CurrentIndex1
					Flag = true
				end
			end
			if Flag then
				IndexChanged:Fire(CurrentIndex)
			end
		end
		
		local function setSelectionByValue(p6): boolean
			-- upvalues: Config (copy), DropDownFrameTextLabel (copy), IndexChanged (copy)
			local Flag = false
			
			for CurrentIndex, Selection in pairs(Config.Selections) do
				if Selection.Text == p6 then
					DropDownFrameTextLabel.Text = Selection.Text
					Config.CurrentIndex = CurrentIndex
					Flag = true
				end
			end
			if Flag then
				IndexChanged:Fire(Config.CurrentIndex)
			end
			return Flag
		end
		
		local function setIsFaded(VREnabled) --[[ Line: 905 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Config (copy)
			if VREnabled then
				Config.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0.5
				Config.DropDownFrame.ImageTransparency = 0.5
				Config.DropDownImage.ImageTransparency = 0.5
			else
				Config.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0
				Config.DropDownFrame.ImageTransparency = 0
				Config.DropDownImage.ImageTransparency = 0
			end
		end
		
		Config.IndexChanged = IndexChanged.Event
		
		function Config:SetSelectionIndex(p7)
			-- upvalues: setSelection (copy)
			setSelection(p7)
		end
		
		function Config:SetSelectionByValue(p7)
			-- upvalues: setSelectionByValue (copy)
			return (setSelectionByValue(p7))
		end
		
		function Config:ResetSelectionIndex()
			-- upvalues: Config (copy), DropDownFrameTextLabel (copy), FeatureSettingsHubLabelChooseOne (copy), Callback (copy)
			Config.CurrentIndex = nil
			DropDownFrameTextLabel.Text = FeatureSettingsHubLabelChooseOne
			Callback()
		end
		
		function Config:GetSelectedIndex()
			-- upvalues: Config (copy)
			return Config.CurrentIndex
		end
		
		function Config:SetZIndex(ZIndex)
			-- upvalues: Config (copy), DropDownImage (copy), DropDownFrameTextLabel (copy)
			Config.DropDownFrame.ZIndex = ZIndex
			DropDownImage.ZIndex = ZIndex
			DropDownFrameTextLabel.ZIndex = ZIndex
		end
		
		function Config:SetInteractable(Value)
			-- upvalues: Interactable (ref), Config (copy), Callback (copy), VRService (upval), Enabled (ref), Flag (ref), setIsFaded (copy)
			Interactable = Value
			Config.DropDownFrame.Selectable = Interactable
			
			if Interactable then
				Config.DropDownFrame.DropDownFrameTextLabel.TextTransparency = 0
				Config.DropDownFrame.ImageTransparency = 0
				Config.DropDownImage.ImageTransparency = 0
				
				if not VRService.VREnabled then
					Config:SetZIndex(2)
				end
			else
				Callback()
				setIsFaded(VRService.VREnabled)
				if not VRService.VREnabled then
					Config:SetZIndex(1)
				end
			end
			Enabled.Value = Value and not Flag
			Config.DropDownImage.Visible = Value
			
			if Value then
				Config.DropDownFrame.ImageTransparency = 0
			else
				Config.DropDownFrame.ImageTransparency = 0.5
			end
		end
		
		function Config:SetAutoLocalize(AutoLocalize)
			-- upvalues: Button (copy)
			Button.AutoLocalize = AutoLocalize
		end
		
		function Config:UpdateDropDownList(List)
			-- upvalues: v1 (ref), Config (copy), VRService (upval), ThemeModule (upval), CreateFunction (upval), _Color3 (copy), SelectionTextColorNormal (copy), ScrollFrame (copy), CurrentIndex (copy), DropDownFrameTextLabel (copy), SelectionTextColorHighlighted (copy), Callback (copy), IndexChanged (copy), UserInputService (upval), GuiService (upval), Guid (copy), Button (copy), Parent (copy), usesSelectedObject (upval)
			v1 = List
			
			if Config.Selections then
				for i = 1, #Config.Selections do
					Config.Selections[i]:Destroy()
				end
			end
			Config.Selections = {}
			Config.SelectionInfo = {}
			local VREnabled = VRService.VREnabled
			local Bold = VREnabled and ThemeModule.font(Enum.Font.SourceSansBold, "Bold") or ThemeModule.font(Enum.Font.SourceSans, "UtilityText")
			local TextSizeResult = VREnabled and ThemeModule.textSize(36) or ThemeModule.textSize(24, "UtilityText")
			local YOffset: number = if VREnabled then 70 else 50
			local NewYOffset = YOffset + 1
			local XOffset: number = if VREnabled then 600 else 400
			local A = 0
			
			for CurrentIndex1, Text1 in pairs(List) do
				local SelectionImageObject = CreateFunction("Frame")({
					BackgroundTransparency = 0.7,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0)
				})
				CreateFunction("UICorner")({
					CornerRadius = ThemeModule.DefaultCornerRadius,
					Parent = SelectionImageObject
				})
				local Text = Text1
				local Subtitle = ""
				local IsTable = typeof(Text1) == "table"
				
				if IsTable then
					Text = Text1.title
					Subtitle = Text1.subtitle
					A += 10
				end
				local Label = nil
				
				if IsTable then
					Label = CreateFunction("TextButton")({
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						AutoButtonColor = false,
						ZIndex = 10,
						Name = "Selection" .. tostring(CurrentIndex1),
						TextYAlignment = Enum.TextYAlignment.Top,
						Size = UDim2.new(1, -28, 0, YOffset + 10),
						Position = UDim2.new(0, 14, 0, (CurrentIndex1 - 1) * (NewYOffset + 10)),
						TextColor3 = VRService.VREnabled and _Color3 or SelectionTextColorNormal,
						Font = Bold,
						TextSize = TextSizeResult,
						Text = Text,
						SelectionImageObject = SelectionImageObject,
						Parent = ScrollFrame
					})
					local _ = CreateFunction("TextLabel")({
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ZIndex = 10,
						Name = "Subtitle" .. tostring(CurrentIndex1),
						Size = UDim2.new(1, -28, 0, YOffset * 0.8),
						Position = UDim2.new(0, 14, 0, 15),
						TextColor3 = VRService.VREnabled and _Color3 or SelectionTextColorNormal,
						Font = Bold,
						TextSize = TextSizeResult * 0.8,
						Text = Subtitle,
						Parent = Label
					})
				else
					Label = CreateFunction("TextButton")({
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						AutoButtonColor = false,
						ZIndex = 10,
						Name = "Selection" .. tostring(CurrentIndex1),
						Size = UDim2.new(1, -28, 0, YOffset),
						Position = UDim2.new(0, 14, 0, (CurrentIndex1 - 1) * NewYOffset),
						TextColor3 = VRService.VREnabled and _Color3 or SelectionTextColorNormal,
						Font = Bold,
						TextSize = TextSizeResult,
						Text = Text1,
						SelectionImageObject = SelectionImageObject,
						Parent = ScrollFrame
					})
				end
				if CurrentIndex1 == CurrentIndex then
					Config.CurrentIndex = CurrentIndex1
					DropDownFrameTextLabel.Text = Text
					Label.TextColor3 = SelectionTextColorHighlighted
				elseif not CurrentIndex and CurrentIndex1 == 1 then
					Label.TextColor3 = SelectionTextColorHighlighted
				end
				local function Callback1()
					-- upvalues: DropDownFrameTextLabel (upval), Label (ref), Callback (upval), Config (upval), CurrentIndex1 (copy), IndexChanged (upval)
					DropDownFrameTextLabel.Text = Label.Text
					Callback()
					Config.CurrentIndex = CurrentIndex1
					IndexChanged:Fire(CurrentIndex1)
				end
				
				Label.MouseButton1Click:Connect(Callback1)
				Label.MouseEnter:Connect(function()
					-- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), Label (ref), usesSelectedObject (upval)
					if usesSelectedObject() then
						GuiService.SelectedCoreObject = Label
					end
				end)
				Config.Selections[CurrentIndex1] = Label
				Config.SelectionInfo[Label] = { Clicked = Callback1 }
			end
			GuiService:RemoveSelectionGroup(Guid)
			GuiService:AddSelectionTuple(Guid, unpack(Config.Selections))
			ScrollFrame.CanvasSize = UDim2.new(1, -20, 0, #List * NewYOffset + A)
			
			local function updateDropDownSize()
				-- upvalues: ScrollFrame (upval), Button (upval), Parent (upval), XOffset (copy)
				if ScrollFrame.CanvasSize.Y.Offset < Button.AbsoluteSize.Y - 10 then
					Parent.Size = UDim2.new(0, XOffset, 0, ScrollFrame.CanvasSize.Y.Offset + 25)
				else
					Parent.Size = UDim2.new(0, XOffset, 0.9, 0)
				end
			end
			
			Button.Changed:Connect(function(p7)
				-- upvalues: updateDropDownSize (copy)
				if p7 == "AbsoluteSize" then
					updateDropDownSize()
				end
			end)
			updateDropDownSize()
		end
		
		Config:UpdateDropDownList(p5)
		Button.MouseButton1Click:Connect(Callback)
		HubRef.PoppedMenu:Connect(function(Button1)
			-- upvalues: Button (copy), Callback (copy)
			if Button1 == Button then
				Callback()
			end
		end)
		
		return Config
	else
		error("CreateDropDown dropDownStringTable (first arg) is not a table", 2)
		
		return Config
	end
end

local function CreateSelector(p7, CurrentIndex)
	-- upvalues: CreateFunction (copy), SelectionImageObject (copy), ThemeModule (copy), ArrowColor (copy), UserInputService (copy), ArrowColorHover (copy), addHoverState (copy), FFlagAddFromUserToIndexChangedModule (copy), VRService (copy), GuiService (copy), EaseOutQuad (copy), ArrowColorInactive (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), ShouldSelectorArrowStepModule (copy), Computed (copy), Computed1 (copy), T (copy), isPortrait (copy), usesSelectedObject (copy)
	local A = 0
	local Config = { HubRef = nil, SetSelectionIndex = nil }
	
	if type(p7) ~= "table" then
		error("CreateSelector selectionStringTable (first arg) is not a table", 2)
		
		return Config
	end
	local IndexChanged = Instance.new("BindableEvent")
	IndexChanged.Name = "IndexChanged"
	local Interactable = true
	Config.CurrentIndex = 0
	Config.SelectorFrame = CreateFunction("ImageButton")({
		Name = "Selector",
		Image = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		ZIndex = 2,
		NextSelectionLeft = Config.SelectorFrame,
		NextSelectionRight = Config.SelectorFrame,
		Size = UDim2.new(0.6, 0, 0, 50),
		Position = UDim2.new(1, 0, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		SelectionImageObject = SelectionImageObject
	})
	local Parent = CreateFunction("ImageButton")({
		Name = "LeftButton",
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 3,
		Selectable = false,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(0, ThemeModule.SelectorArrowButtonWidth, 0, 50),
		SelectionImageObject = SelectionImageObject,
		Parent = Config.SelectorFrame
	})
	local Parent1 = CreateFunction("ImageButton")({
		Name = "RightButton",
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 3,
		Selectable = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.new(0, ThemeModule.SelectorArrowButtonWidth, 0, 50),
		SelectionImageObject = SelectionImageObject,
		Parent = Config.SelectorFrame
	})
	local Image = CreateFunction("ImageLabel")({
		Name = "LeftButton",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/Settings/Slider/Left.png",
		ZIndex = 4,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 18, 0, 30),
		ImageColor3 = ArrowColor,
		Parent = Parent
	})
	local Image1 = CreateFunction("ImageLabel")({
		Name = "RightButton",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/Settings/Slider/Right.png",
		ZIndex = 4,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 18, 0, 30),
		ImageColor3 = ArrowColor,
		Parent = Parent1
	})
	
	if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
		local function v175(Image)
			-- upvalues: ArrowColor (upval)
			Image.ImageColor3 = ArrowColor
		end
		
		local function v176(Image)
			-- upvalues: ArrowColorHover (upval)
			Image.ImageColor3 = ArrowColorHover
		end
		
		addHoverState(Parent, Image, v175, v176)
		addHoverState(Parent1, Image1, v175, v176)
	end
	Config.Selections = {}
	local T1 = {}
	local T2 = {}
	local Callback = nil
	local Button = CreateFunction("ImageButton")({
		Name = "AutoSelectButton",
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 2,
		Position = UDim2.new(0, Parent.Size.X.Offset, 0, 0),
		Size = UDim2.new(1, Parent.Size.X.Offset * -2, 1, 0),
		Parent = Config.SelectorFrame,
		SelectionImageObject = SelectionImageObject
	})
	Button.MouseButton1Click:Connect(function()
		-- upvalues: Interactable (ref), Config (copy), FFlagAddFromUserToIndexChangedModule (upval), Callback (ref), VRService (upval), UserInputService (upval), GuiService (upval), usesSelectedObject (upval)
		if not Interactable then return end
		if #Config.Selections <= 1 then return end
		local NewCurrentIndex = Config.CurrentIndex + 1
		
		if #Config.Selections < NewCurrentIndex then
			NewCurrentIndex = 1
		end
		if FFlagAddFromUserToIndexChangedModule then
			Callback(NewCurrentIndex, 1, true)
		else
			Config:SetSelectionIndex(NewCurrentIndex)
		end
		if usesSelectedObject() then
			GuiService.SelectedCoreObject = Config.SelectorFrame
		end
	end)
	T2[Button] = true
	
	Callback = function(NewCurrentIndex, p8, Enabled)
		-- upvalues: Config (copy), Parent (copy), T1 (ref), EaseOutQuad (upval), FFlagAddFromUserToIndexChangedModule (upval), IndexChanged (copy)
		for CurrentIndex, Selection in pairs(Config.Selections) do
			local IsNewCurrentIndexMatch = CurrentIndex == NewCurrentIndex
			local _UDim2 = UDim2.new(0, Parent.Size.X.Offset, 0, 0)
			local _UDim2_1 = UDim2.new(0, Parent.Size.X.Offset * p8 * 3, 0, 0)
			
			if T1[Selection] then
				_UDim2_1 = UDim2.new(0, Parent.Size.X.Offset * -p8 * 3, 0, 0)
			end
			if _UDim2_1.X.Offset < 0 then
				_UDim2_1 = UDim2.new(0, _UDim2_1.X.Offset + Selection.AbsoluteSize.X / 4, 0, 0)
			end
			if IsNewCurrentIndexMatch then
				T1[Selection] = true
				Selection.Position = _UDim2_1
				Selection.Visible = true
				PropertyTweener(Selection, "TextTransparency", 1, 0, 0.165, EaseOutQuad)
				
				if Selection:IsDescendantOf(game) then
					Selection:TweenPositionInternal(_UDim2, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.15, true)
				else
					Selection.Position = _UDim2
				end
				Config.CurrentIndex = CurrentIndex
				
				if FFlagAddFromUserToIndexChangedModule then
					IndexChanged:Fire(NewCurrentIndex, Enabled == true)
				else
					IndexChanged:Fire(NewCurrentIndex)
				end
			elseif T1[Selection] then
				T1[Selection] = false
				PropertyTweener(Selection, "TextTransparency", 0, 1, 0.165, EaseOutQuad)
				
				if Selection:IsDescendantOf(game) then
					Selection:TweenPositionInternal(_UDim2_1, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.135, true)
				else
					Selection.Position = _UDim2_1
				end
			end
		end
	end
	
	local function stepFunc(Input, A)
		-- upvalues: Interactable (ref), VRService (upval), UserInputService (upval), GuiService (upval), Config (copy), FFlagAddFromUserToIndexChangedModule (upval), Callback (ref), usesSelectedObject (upval)
		if not Interactable then return end
		if Input ~= nil and Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Gamepad1 and Input.UserInputType ~= Enum.UserInputType.Gamepad2 and Input.UserInputType ~= Enum.UserInputType.Gamepad3 and Input.UserInputType ~= Enum.UserInputType.Gamepad4 and Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if usesSelectedObject() then
			GuiService.SelectedCoreObject = Config.SelectorFrame
		end
		local NewCurrentIndex = A + Config.CurrentIndex
		local B: number = if NewCurrentIndex > Config.CurrentIndex then 1 else -1
		
		if #Config.Selections < NewCurrentIndex then
			NewCurrentIndex = 1
		elseif NewCurrentIndex < 1 then
			NewCurrentIndex = #Config.Selections
		end
		if FFlagAddFromUserToIndexChangedModule then
			Callback(NewCurrentIndex, B, true)
		else
			Callback(NewCurrentIndex, B)
		end
	end
	
	local Connection = nil
	
	local function connectToGuiService()
		-- upvalues: Connection (ref), GuiService (upval), Config (copy), T2 (copy), VRService (upval)
		Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
			-- upvalues: Config (upval), GuiService (upval), T2 (upval), VRService (upval)
			if #Config.Selections <= 0 then return end
			if GuiService.SelectedCoreObject ~= nil and T2[GuiService.SelectedCoreObject] and not VRService.VREnabled then
				GuiService.SelectedCoreObject = Config.SelectorFrame
			end
		end)
	end
	
	Config.IndexChanged = IndexChanged.Event
	
	function Config:SetSelectionIndex(NewCurrentIndex)
		-- upvalues: Callback (ref)
		Callback(NewCurrentIndex, 1)
	end
	
	function Config:GetSelectedIndex()
		-- upvalues: Config (copy)
		return Config.CurrentIndex
	end
	
	function Config:SetZIndex(ZIndex)
		-- upvalues: Parent (copy), Parent1 (copy), Image (copy), Image1 (copy), Config (copy)
		Parent.ZIndex = ZIndex
		Parent1.ZIndex = ZIndex
		Image.ZIndex = ZIndex
		Image1.ZIndex = ZIndex
		
		for i = 1, #Config.Selections do
			Config.Selections[i].ZIndex = ZIndex
		end
	end
	
	function Config:SetInteractable(Value)
		-- upvalues: Interactable (ref), Config (copy), Parent (copy), Parent1 (copy), ThemeModule (upval), Image (copy), ArrowColorInactive (upval), Image1 (copy), ArrowColor (upval)
		Interactable = Value
		Config.SelectorFrame.Selectable = Interactable
		Parent.Active = Interactable
		Parent1.Active = Interactable
		Parent.Visible = Interactable
		Parent1.Visible = Interactable
		
		if Interactable then
			for _, Selection1 in pairs(Config.Selections) do
				Selection1.TextColor3 = Color3.fromRGB(255, 255, 255)
			end
			Image.ImageColor3 = ArrowColor
			Image1.ImageColor3 = ArrowColor
		else
			for _, Selection in pairs(Config.Selections) do
				Selection.TextColor3 = ThemeModule.color("NotInteractableSelection", Color3.fromRGB(255, 255, 255))
			end
			Image.ImageColor3 = ArrowColorInactive
			Image1.ImageColor3 = ArrowColorInactive
		end
	end
	
	function Config:UpdateOptions(List)
		-- upvalues: Config (copy), T1 (ref), CreateFunction (upval), Parent (copy), ThemeModule (upval), NoFFlagResponsiveUnitsDeprecateTenFoot (upval), CurrentIndex (copy), Parent1 (copy)
		for _, Selection in pairs(Config.Selections) do
			Selection:Destroy()
		end
		T1 = {}
		Config.Selections = {}
		
		for CurrentIndex1, Text in pairs(List) do
			local Label = CreateFunction("TextLabel")({
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				TextWrapped = true,
				ZIndex = 2,
				Visible = false,
				Name = "Selection" .. tostring(CurrentIndex1),
				Size = UDim2.new(1, Parent.Size.X.Offset * -2, 1, 0),
				Position = UDim2.new(1, 0, 0, 0),
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextYAlignment = Enum.TextYAlignment.Center,
				Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityText"),
				TextSize = ThemeModule.textSize(24, "UtilityText"),
				Text = Text,
				Parent = Config.SelectorFrame
			})
			
			if NoFFlagResponsiveUnitsDeprecateTenFoot then
				Label.TextSize = ThemeModule.textSize(36)
			end
			if CurrentIndex1 == CurrentIndex then
				Config.CurrentIndex = CurrentIndex1
				Label.Position = UDim2.new(0, Parent.Size.X.Offset, 0, 0)
				Label.Visible = true
				T1[Label] = true
			else
				T1[Label] = false
			end
			Config.Selections[CurrentIndex1] = Label
		end
		local Visible = #Config.Selections > 1
		Parent.Visible = Visible
		Parent1.Visible = Visible
	end
	
	VRService.Changed:Connect(function(p9)
		-- upvalues: VRService (upval), Parent (copy), Parent1 (copy), Button (copy)
		if p9 == "VREnabled" then
			local VREnabled = VRService.VREnabled
			Parent.Selectable = VREnabled
			Parent1.Selectable = VREnabled
			Button.Selectable = VREnabled
		end
	end)
	local VREnabled = VRService.VREnabled
	Parent.Selectable = VREnabled
	Parent1.Selectable = VREnabled
	Button.Selectable = VREnabled
	Parent.InputBegan:Connect(function(Input)
		-- upvalues: ShouldSelectorArrowStepModule (upval), Computed (upval), Computed1 (upval), Interactable (ref), VRService (upval), UserInputService (upval), GuiService (upval), Config (copy), FFlagAddFromUserToIndexChangedModule (upval), Callback (ref), usesSelectedObject (upval)
		if ShouldSelectorArrowStepModule(Input.UserInputType, Computed(false), Computed1(false)) then
			if not Interactable then return end
			if usesSelectedObject() then
				GuiService.SelectedCoreObject = Config.SelectorFrame
			end
			local NewCurrentIndex = -1 + Config.CurrentIndex
			local A: number = if NewCurrentIndex > Config.CurrentIndex then 1 else -1
			
			if #Config.Selections < NewCurrentIndex then
				NewCurrentIndex = 1
			elseif NewCurrentIndex < 1 then
				NewCurrentIndex = #Config.Selections
			end
			if FFlagAddFromUserToIndexChangedModule then
				Callback(NewCurrentIndex, A, true)
				
				return
			end
			Callback(NewCurrentIndex, A)
		end
	end)
	Parent1.InputBegan:Connect(function(Input)
		-- upvalues: ShouldSelectorArrowStepModule (upval), Computed (upval), Computed1 (upval), Interactable (ref), VRService (upval), UserInputService (upval), GuiService (upval), Config (copy), FFlagAddFromUserToIndexChangedModule (upval), Callback (ref), usesSelectedObject (upval)
		if ShouldSelectorArrowStepModule(Input.UserInputType, Computed(false), Computed1(false)) then
			if not Interactable then return end
			if usesSelectedObject() then
				GuiService.SelectedCoreObject = Config.SelectorFrame
			end
			local NewCurrentIndex = 1 + Config.CurrentIndex
			local A: number = if NewCurrentIndex > Config.CurrentIndex then 1 else -1
			
			if #Config.Selections < NewCurrentIndex then
				NewCurrentIndex = 1
			elseif NewCurrentIndex < 1 then
				NewCurrentIndex = #Config.Selections
			end
			if FFlagAddFromUserToIndexChangedModule then
				Callback(NewCurrentIndex, A, true)
				
				return
			end
			Callback(NewCurrentIndex, A)
		end
	end)
	local v2 = true
	Config:UpdateOptions(p7)
	UserInputService.InputBegan:Connect(function(Input)
		-- upvalues: Interactable (ref), v2 (ref), GuiService (upval), Config (copy), VRService (upval), UserInputService (upval), FFlagAddFromUserToIndexChangedModule (upval), Callback (ref), usesSelectedObject (upval)
		if not Interactable then return end
		if not v2 then return end
		if Input.UserInputType ~= Enum.UserInputType.Gamepad1 and Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if GuiService.SelectedCoreObject ~= Config.SelectorFrame then return end
		if Input.KeyCode == Enum.KeyCode.DPadLeft or Input.KeyCode == Enum.KeyCode.Left or Input.KeyCode == Enum.KeyCode.A then
			if not Interactable then return end
			if Input ~= nil and Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Gamepad1 and Input.UserInputType ~= Enum.UserInputType.Gamepad2 and Input.UserInputType ~= Enum.UserInputType.Gamepad3 and Input.UserInputType ~= Enum.UserInputType.Gamepad4 and Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
			if usesSelectedObject() then
				GuiService.SelectedCoreObject = Config.SelectorFrame
			end
			local NewCurrentIndex = -1 + Config.CurrentIndex
			local A: number = if NewCurrentIndex > Config.CurrentIndex then 1 else -1
			
			if #Config.Selections < NewCurrentIndex then
				NewCurrentIndex = 1
			elseif NewCurrentIndex < 1 then
				NewCurrentIndex = #Config.Selections
			end
			if FFlagAddFromUserToIndexChangedModule then
				Callback(NewCurrentIndex, A, true)
			else
				Callback(NewCurrentIndex, A)
			end
		else
			if Input.KeyCode == Enum.KeyCode.DPadRight or Input.KeyCode == Enum.KeyCode.Right or Input.KeyCode == Enum.KeyCode.D then
				if not Interactable then return end
				if Input ~= nil and Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Gamepad1 and Input.UserInputType ~= Enum.UserInputType.Gamepad2 and Input.UserInputType ~= Enum.UserInputType.Gamepad3 and Input.UserInputType ~= Enum.UserInputType.Gamepad4 and Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
				if usesSelectedObject() then
					GuiService.SelectedCoreObject = Config.SelectorFrame
				end
				local CountSelections = 1 + Config.CurrentIndex
				local B: number = if CountSelections > Config.CurrentIndex then 1 else -1
				
				if #Config.Selections < CountSelections then
					CountSelections = 1
				elseif CountSelections < 1 then
					CountSelections = #Config.Selections
				end
				if FFlagAddFromUserToIndexChangedModule then
					Callback(CountSelections, B, true)
					
					return
				end
				Callback(CountSelections, B)
			end
		end
	end)
	UserInputService.InputChanged:Connect(function(Input)
		-- upvalues: Interactable (ref), v2 (ref), A (ref), GuiService (upval), Config (copy), stepFunc (copy)
		if not Interactable then return end
		if not v2 then
			A = 0
			
			return
		end
		if Input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(Config.SelectorFrame.Parent) then return end
		if Input.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end
		if Input.Position.X > 0.8 and Input.Delta.X > 0 and A ~= 1 then
			A = 1
			stepFunc(Input, A)
			
			return
		end
		if Input.Position.X < -0.8 and Input.Delta.X < 0 and A ~= -1 then
			A = -1
			stepFunc(Input, A)
			
			return
		end
		if math.abs(Input.Position.X) < 0.8 then
			A = 0
		end
	end)
	Config.SelectorFrame.AncestryChanged:Connect(function(_, NewParent)
		-- upvalues: v2 (ref), Connection (ref), GuiService (upval), Config (copy), T2 (copy), VRService (upval)
		v2 = NewParent
		
		if v2 then
			Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
				-- upvalues: Config (upval), GuiService (upval), T2 (upval), VRService (upval)
				if #Config.Selections <= 0 then return end
				if GuiService.SelectedCoreObject ~= nil and T2[GuiService.SelectedCoreObject] and not VRService.VREnabled then
					GuiService.SelectedCoreObject = Config.SelectorFrame
				end
			end)
		elseif Connection then
			Connection:Disconnect()
		end
	end)
	
	local function onResized(_, p9)
		-- upvalues: ThemeModule (upval), NoFFlagResponsiveUnitsDeprecateTenFoot (upval), Config (copy)
		local TextSizeResult = if p9 then ThemeModule.textSize(16) else NoFFlagResponsiveUnitsDeprecateTenFoot and ThemeModule.textSize(36) or ThemeModule.textSize(24, "UtilityText")
		
		for _, Selection in pairs(Config.Selections) do
			Selection.TextSize = TextSizeResult
		end
	end
	
	T[Config.SelectorFrame] = onResized
	local _Vector2 = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	onResized(_Vector2, isPortrait())
	Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
		-- upvalues: Config (copy), GuiService (upval), T2 (copy), VRService (upval)
		if #Config.Selections <= 0 then return end
		if GuiService.SelectedCoreObject ~= nil and T2[GuiService.SelectedCoreObject] and not VRService.VREnabled then
			GuiService.SelectedCoreObject = Config.SelectorFrame
		end
	end)
	
	return Config
end

local function ShowAlert(Text, p9, p10, Callback, p11)
	-- upvalues: CoreGui (copy), VRService (copy), IsInExperienceUIVREnabled (copy), CorePackages1 (copy), CreateFunction (copy), ThemeModule (copy), HttpService (copy), ContextActionService (copy), GuiService (copy), MakeButton (copy), UserInputService (copy), usesSelectedObject (copy)
	local RobloxGui = CoreGui.RobloxGui
	
	if RobloxGui:FindFirstChild("AlertViewFullScreen") then return end
	local Parent = nil
	
	local function onVREnabled(p12)
		-- upvalues: VRService (upval), IsInExperienceUIVREnabled (upval), CorePackages1 (upval), RobloxGui (ref), CoreGui (upval), Parent (ref)
		if p12 ~= "VREnabled" then return end
		local SettingsMenu = nil
		
		if VRService.VREnabled then
			if IsInExperienceUIVREnabled then
				local VrSpatialUiModule = require(CorePackages1.Workspace.Packages.VrSpatialUi)
				RobloxGui = VrSpatialUiModule.UIManager.getInstance():getPanelObject(VrSpatialUiModule.Constants.PanelType.MoreMenu)
			else
				SettingsMenu = require(CorePackages1.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu")
				RobloxGui = SettingsMenu:GetGUI()
			end
		else
			RobloxGui = CoreGui.RobloxGui
		end
		if Parent and Parent.Parent ~= nil then
			Parent.Parent = RobloxGui
			
			if VRService.VREnabled and not IsInExperienceUIVREnabled then
				SettingsMenu:SetSubpanelDepth(Parent, 0.5)
			end
		end
	end
	
	local ChangedConnection = VRService.Changed:Connect(onVREnabled)
	Parent = CreateFunction("ImageLabel")({
		Name = "AlertViewBacking",
		Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButton.png",
		BackgroundTransparency = 1,
		ImageTransparency = 1,
		ZIndex = 9,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(8, 6, 46, 44),
		Size = UDim2.new(0, 400, 0, 350),
		Position = UDim2.new(0.5, -200, 0.5, -175),
		Parent = RobloxGui
	})
	onVREnabled("VREnabled")
	
	if p11 or not IsInExperienceUIVREnabled and VRService.VREnabled then
		Parent.ImageTransparency = 0
	else
		Parent.Size = UDim2.new(0.8, 0, 0, 350)
		Parent.Position = UDim2.new(0.1, 0, 0.1, 0)
	end
	if CoreGui.RobloxGui.AbsoluteSize.Y <= Parent.Size.Y.Offset then
		Parent.Size = UDim2.new(Parent.Size.X.Scale, Parent.Size.X.Offset, Parent.Size.Y.Scale, CoreGui.RobloxGui.AbsoluteSize.Y)
		Parent.Position = UDim2.new(Parent.Position.X.Scale, -Parent.Size.X.Offset / 2, 0.5, -Parent.Size.Y.Offset / 2)
	end
	if not p11 then
		CreateFunction("UICorner")({
			CornerRadius = ThemeModule.DefaultCornerRadius,
			Parent = Parent
		})
		Parent.BackgroundColor3 = ThemeModule.color("MenuContainer")
		Parent.BackgroundTransparency = ThemeModule.transparency("MenuContainer")
	end
	local _ = CreateFunction("TextLabel")({
		Name = "AlertViewText",
		BackgroundTransparency = 1,
		TextWrapped = true,
		ZIndex = 10,
		Size = UDim2.new(0.95, 0, 0.6, 0),
		Position = UDim2.new(0.025, 0, 0.05, 0),
		Font = ThemeModule.font(Enum.Font.SourceSansBold, "Bold"),
		TextSize = ThemeModule.textSize(36),
		Text = Text,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		Parent = Parent
	})
	local _ = CreateFunction("ImageLabel")({ Image = "", BackgroundTransparency = 1 })
	local Guid = HttpService:GenerateGUID(false)
	
	local function FunctionToBind(_, UserInputState)
		-- upvalues: VRService (upval), Parent (ref), IsInExperienceUIVREnabled (upval), CorePackages1 (upval), Callback (copy), ContextActionService (upval), Guid (copy), GuiService (upval), p10 (copy), ChangedConnection (copy)
		if VRService.VREnabled and (UserInputState == Enum.UserInputState.Begin or UserInputState == Enum.UserInputState.Cancel) then return end
		if not Parent then return end
		if VRService.VREnabled and not IsInExperienceUIVREnabled then
			require(CorePackages1.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetSubpanelDepth(Parent, 0)
		end
		Parent:Destroy()
		Parent = nil
		
		if Callback then
			Callback()
		end
		ContextActionService:UnbindCoreAction(Guid)
		GuiService.SelectedCoreObject = nil
		
		if p10 then
			p10:ShowBar()
		end
		if ChangedConnection then
			ChangedConnection:Disconnect()
		end
	end
	
	local _UDim2 = UDim2.new(1, -20, 0, 60)
	local _UDim2_1 = UDim2.new(0, 10, 0.65, 0)
	
	if not p11 then
		_UDim2 = UDim2.new(0, 200, 0, 50)
		_UDim2_1 = UDim2.new(0.5, -100, 0.65, 0)
	end
	local AlertViewButton, AlertViewButton2 = MakeButton("AlertViewButton", p9, _UDim2, FunctionToBind)
	AlertViewButton.Position = _UDim2_1
	AlertViewButton.NextSelectionLeft = AlertViewButton
	AlertViewButton.NextSelectionRight = AlertViewButton
	AlertViewButton.NextSelectionUp = AlertViewButton
	AlertViewButton.NextSelectionDown = AlertViewButton
	AlertViewButton.ZIndex = 9
	AlertViewButton2.ZIndex = AlertViewButton.ZIndex
	AlertViewButton.Parent = Parent
	
	if usesSelectedObject() then
		GuiService.SelectedCoreObject = AlertViewButton
	end
	GuiService.SelectedCoreObject = AlertViewButton
	ContextActionService:BindCoreAction(Guid, FunctionToBind, false, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonA)
	
	if p10 and (if IsInExperienceUIVREnabled then true else not VRService.VREnabled) then
		p10:HideBar()
		p10.Pages.CurrentPage:Hide(1, 1)
	end
end

local function CreateNewSlider(p9, CurrentStep, MinStep, Text, Text1)
	-- upvalues: HttpService (copy), Signal (copy), CreateFunction (copy), SelectionImageObject (copy), RobloxGui (copy), ThemeModule (copy), UserInputService (copy), ArrowColorHover (copy), ArrowColor (copy), ArrowColorHover (copy), addHoverState (copy), SelectedColor (copy), NonSelectedColor (copy), FFlagUIScaleEngineOptions (copy), FFlagUIScaleSliderImprovementsModule (copy), VRService (copy), GuiService (copy), RunService (copy), isTouchInput (copy), usesSelectedObject (copy)
	local T = {}
	local Number: number? = tonumber(p9)
	local CurrentStep1 = CurrentStep
	local v3 = 0
	local CurrentTime = nil
	local Selectable = true
	local EnabledSteps = nil
	local NoVREnabled = false
	local Flag = false
	local v4 = nil
	local Guid = HttpService:GenerateGUID(false)
	
	if Number <= 0 then
		error("CreateNewSlider failed because numOfSteps (first arg) is 0 or negative, please supply a positive integer", 2)
		
		return
	end
	local Text2 = Text or Text1
	local ValueChanged = Instance.new("BindableEvent")
	ValueChanged.Name = "ValueChanged"
	local NewSignal = Signal.new()
	T.SliderFrame = CreateFunction("ImageButton")({
		Name = "Slider",
		Image = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		ZIndex = 2,
		NextSelectionLeft = T.SliderFrame,
		NextSelectionRight = T.SliderFrame,
		Size = UDim2.new(0.6, 0, 0, 50),
		AutomaticSize = if Text2 then Enum.AutomaticSize.Y else nil,
		Position = UDim2.new(1, 0, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		SelectionImageObject = SelectionImageObject
	})
	local v5 = nil
	
	if Text2 then
		v5 = CreateFunction("Frame")({
			Name = "StepsAndButtonsContainer",
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 50),
			Parent = T.SliderFrame
		})
		CreateFunction("UIListLayout")({
			Name = "UIListLayout",
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = T.SliderFrame
		})
		local Parent = CreateFunction("Frame")({
			Name = "SliderLabels",
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = T.SliderFrame
		})
		CreateFunction("UIPadding")({
			Name = "UIPadding",
			PaddingRight = UDim.new(0, 50),
			PaddingLeft = UDim.new(0, 50),
			Parent = Parent
		})
		
		local function isWideEnough(): boolean --[[ Line: 1890 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: RobloxGui (upval)
			return RobloxGui.AbsoluteSize.X > 460
		end
		
		if Text then
			T.LeftLabel = CreateFunction("TextLabel")({
				Name = "LeftLabel",
				TextTransparency = 0.25,
				TextWrapped = true,
				BackgroundTransparency = 1,
				Text = Text,
				Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityRow"),
				TextSize = ThemeModule.textSize(18, "UtilityRow"),
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = Parent,
				Visible = if isWideEnough() then true else false
			})
		end
		if Text1 then
			T.RightLabel = CreateFunction("TextLabel")({
				Name = "RightLabel",
				TextTransparency = 0.25,
				TextWrapped = true,
				BackgroundTransparency = 1,
				Text = Text1,
				Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityRow"),
				TextSize = ThemeModule.textSize(18, "UtilityRow"),
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextXAlignment = Enum.TextXAlignment.Right,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = Parent,
				Visible = if isWideEnough() then true else false
			})
		end
		RobloxGui:GetPropertyChangedSignal("AbsoluteSize"):connect(function()
			-- upvalues: T (copy), RobloxGui (upval), isWideEnough (copy)
			if T.LeftLabel then
				T.LeftLabel.Visible = isWideEnough()
			end
			if T.RightLabel then
				T.RightLabel.Visible = isWideEnough()
			end
		end)
	end
	T.StepsContainer = CreateFunction("Frame")({
		Name = "StepsContainer",
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -100, 1, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Parent = if Text2 then v5 else T.SliderFrame
	})
	local Parent1 = CreateFunction("ImageButton")({
		Name = "LeftButton",
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 3,
		Selectable = false,
		Active = true,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(0, ThemeModule.SelectorArrowButtonWidth, 0, 50),
		SelectionImageObject = SelectionImageObject,
		Parent = if Text2 then v5 else T.SliderFrame
	})
	local Parent2 = CreateFunction("ImageButton")({
		Name = "RightButton",
		BackgroundTransparency = 1,
		Image = "",
		ZIndex = 3,
		Selectable = false,
		Active = true,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.new(0, ThemeModule.SelectorArrowButtonWidth, 0, 50),
		SelectionImageObject = SelectionImageObject,
		Parent = if Text2 then v5 else T.SliderFrame
	})
	local v6 = CreateFunction("ImageLabel")({
		Name = "LeftButton",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/Settings/Slider/Less.png",
		ZIndex = 4,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 30, 0, 30),
		Parent = Parent1,
		ImageColor3 = isTouchInput() and ArrowColorHover or ArrowColor
	})
	local v7 = CreateFunction("ImageLabel")({
		Name = "RightButton",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/Settings/Slider/More.png",
		ZIndex = 4,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 30, 0, 30),
		Parent = Parent2,
		ImageColor3 = isTouchInput() and ArrowColorHover or ArrowColor
	})
	
	if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
		local function v241(Image)
			-- upvalues: ArrowColor (upval)
			Image.ImageColor3 = ArrowColor
		end
		
		local function v242(Image)
			-- upvalues: ArrowColorHover (upval)
			Image.ImageColor3 = ArrowColorHover
		end
		
		addHoverState(Parent1, v6, v241, v242)
		addHoverState(Parent2, v7, v241, v242)
	end
	T.Steps = {}
	local XScale = 1 / Number
	
	for i = 1, Number do
		local Parent = CreateFunction("ImageButton")({
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Active = false,
			Image = "",
			ZIndex = 3,
			Selectable = false,
			ImageTransparency = 0.36,
			Name = "Step" .. tostring(i),
			BackgroundColor3 = SelectedColor,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new((i - 1) * XScale, 2, 0.5, 0),
			Size = UDim2.new(XScale, -4, 0, 24),
			Parent = T.StepsContainer,
			SelectionImageObject = SelectionImageObject
		})
		
		if CurrentStep1 < i then
			Parent.BackgroundColor3 = NonSelectedColor
		end
		if i == 1 or i == Number then
			CreateFunction("UICorner")({
				CornerRadius = ThemeModule.DefaultCornerRadius,
				Parent = Parent
			})
			CreateFunction("Frame")({
				Name = "Filler",
				BorderSizePixel = 0,
				BackgroundColor3 = Parent.BackgroundColor3,
				Parent = Parent,
				Size = UDim2.new(0.25, 0, 1, 0),
				Position = if i == 1 then UDim2.new(0.75, 0, 0, 0) else UDim2.new(0, 0, 0, 0)
			})
		end
		T.Steps[#T.Steps + 1] = Parent
	end
	local function hideSelection()
		-- upvalues: Number (copy), T (copy), NonSelectedColor (upval), FFlagUIScaleEngineOptions (upval), EnabledSteps (ref)
		for i = 1, Number do
			T.Steps[i].BackgroundColor3 = NonSelectedColor
			
			if FFlagUIScaleEngineOptions and EnabledSteps then
				T.Steps[i].BackgroundTransparency = if EnabledSteps[i] then 0 else 0.8
			elseif i == 1 or i == Number then
				T.Steps[i].Filler.BackgroundColor3 = NonSelectedColor
			end
		end
	end
	
	local function showSelection()
		-- upvalues: Number (copy), CurrentStep1 (ref), FFlagUIScaleEngineOptions (upval), EnabledSteps (ref), FFlagUIScaleSliderImprovementsModule (upval), T (copy), SelectedColor (upval)
		for i = 1, Number do
			if CurrentStep1 < i then break end
			if FFlagUIScaleEngineOptions and EnabledSteps then
				if EnabledSteps[i] or i == CurrentStep1 and not FFlagUIScaleSliderImprovementsModule then
					T.Steps[i].BackgroundTransparency = 0
					T.Steps[i].BackgroundColor3 = SelectedColor
				end
			else
				T.Steps[i].BackgroundColor3 = SelectedColor
				
				if i == 1 or i == Number then
					T.Steps[i].Filler.BackgroundColor3 = SelectedColor
				end
			end
		end
	end
	
	local function updateEnabledArrows() --[[ Line: 2086 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: EnabledSteps (ref), CurrentStep1 (ref), Parent1 (copy), Selectable (ref), Parent2 (copy)
		local Enabled = false
		local Enabled1 = false
		
		for i, EnabledStep in EnabledSteps do
			if EnabledStep then
				Enabled = Enabled or i < CurrentStep1
				Enabled1 = Enabled1 or CurrentStep1 < i
			end
		end
		Parent1.Visible = Selectable and Enabled
		Parent2.Visible = Selectable and Enabled1
	end
	
	local function setCurrentStep(Value: number, p10)
		-- upvalues: FFlagUIScaleEngineOptions (upval), EnabledSteps (ref), CurrentStep1 (ref), Number (copy), MinStep (ref), Parent1 (copy), Parent2 (copy), Selectable (ref), hideSelection (copy), showSelection (copy), CurrentTime (ref), FFlagUIScaleSliderImprovementsModule (upval), NoVREnabled (ref), Flag (ref), NewSignal (copy), ValueChanged (copy), updateEnabledArrows (copy)
		if FFlagUIScaleEngineOptions and EnabledSteps and not p10 and Value ~= CurrentStep1 then
			Value = math.clamp(Value, 1, Number)
			local A: number = if Value < CurrentStep1 then -1 else 1
			while not EnabledSteps[Value] do
				Value += A
				
				if Value < 1 or Number < Value then return end
			end
		end
		if not MinStep then
			MinStep = 0
		end
		Parent1.Visible = true
		Parent2.Visible = true
		
		if Value <= MinStep then
			Value = MinStep
			Parent1.Visible = false
		end
		if Number <= Value then
			Value = Number
			Parent2.Visible = false
		end
		if CurrentStep1 == Value then
			if FFlagUIScaleEngineOptions and EnabledSteps then
				updateEnabledArrows()
			end
		else
			CurrentStep1 = Value
			
			if FFlagUIScaleEngineOptions and EnabledSteps then
				updateEnabledArrows()
			end
			hideSelection()
			showSelection()
			CurrentTime = tick()
			
			if FFlagUIScaleSliderImprovementsModule and NoVREnabled then
				Flag = true
				
				return
			end
			if NewSignal then
				NewSignal:fire(CurrentStep1)
			else
				ValueChanged:Fire(CurrentStep1)
			end
		end
	end
	
	local function endDeferredValueChanged() --[[ Line: 2153 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: NoVREnabled (ref), v4 (ref), Flag (ref), NewSignal (copy), CurrentStep1 (ref), ValueChanged (copy)
		NoVREnabled = false
		v4 = nil
		
		if not Flag then return end
		Flag = false
		
		if NewSignal then
			NewSignal:fire(CurrentStep1)
		else
			ValueChanged:Fire(CurrentStep1)
		end
	end
	
	local function isActivateEvent(Input): boolean --[[ Line: 2167 | Recovered 7 calls inlined by the compiler ]]
		return if Input then Input.UserInputType == Enum.UserInputType.MouseButton1 or (Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.Gamepad1 and Input.KeyCode == Enum.KeyCode.ButtonA) else false
	end
	
	local function mouseDownFunc(Input, CurrentStep, p11)
		-- upvalues: Selectable (ref), FFlagUIScaleEngineOptions (upval), EnabledSteps (ref), VRService (upval), UserInputService (upval), GuiService (upval), T (copy), FFlagUIScaleSliderImprovementsModule (upval), v4 (ref), NoVREnabled (ref), Flag (ref), NewSignal (copy), CurrentStep1 (ref), ValueChanged (copy), v3 (ref), Number (copy), setCurrentStep (copy), endDeferredValueChanged (copy), isActivateEvent (copy), usesSelectedObject (upval)
		if not Selectable then return end
		if FFlagUIScaleEngineOptions and EnabledSteps and not p11 and not EnabledSteps[CurrentStep] then return end
		if Input == nil then return end
		if not isActivateEvent(Input) then return end
		if usesSelectedObject() and not VRService.VREnabled then
			GuiService.SelectedCoreObject = T.SliderFrame
		end
		if FFlagUIScaleSliderImprovementsModule and Input ~= v4 then
			endDeferredValueChanged()
			NoVREnabled = FFlagUIScaleEngineOptions and (EnabledSteps ~= nil and (not p11 and not VRService.VREnabled))
			v4 = if NoVREnabled then Input else nil
		end
		if VRService.VREnabled then
			v3 = 0
		elseif p11 then
			v3 = CurrentStep - CurrentStep1
		else
			v3 = 0
			local InputChangedConnection = nil
			local Connection = nil
			InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
				-- upvalues: Number (upval), T (upval), setCurrentStep (upval)
				if Input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
				local X = Input.Position.X
				
				for i = 1, Number do
					local X1 = T.Steps[i].AbsolutePosition.X
					local X2 = T.Steps[i].AbsoluteSize.X
					
					if X1 <= X and X <= X1 + X2 then
						setCurrentStep(i)
						break
					end
					if i == 1 and X < X1 then
						setCurrentStep(0)
						break
					end
					if i == Number and X1 <= X then
						setCurrentStep(i)
						break
					end
				end
			end)
			Connection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: v3 (upval), Connection (ref), InputChangedConnection (ref), FFlagUIScaleSliderImprovementsModule (upval), NoVREnabled (upval), v4 (upval), Flag (upval), NewSignal (upval), CurrentStep1 (upval), ValueChanged (upval), isActivateEvent (upval)
				if not isActivateEvent(Input) then return end
				v3 = 0
				Connection:Disconnect()
				InputChangedConnection:Disconnect()
				
				if FFlagUIScaleSliderImprovementsModule and NoVREnabled then
					NoVREnabled = false
					v4 = nil
					
					if not Flag then return end
					Flag = false
					
					if NewSignal then
						NewSignal:fire(CurrentStep1)
						
						return
					end
					ValueChanged:Fire(CurrentStep1)
				end
			end)
		end
		setCurrentStep(CurrentStep)
	end
	
	local function mouseUpFunc(Input)
		-- upvalues: Selectable (ref), v3 (ref), isActivateEvent (copy)
		if not Selectable then return end
		if isActivateEvent(Input) then
			v3 = 0
		end
	end
	
	T.ValueChanged = ValueChanged.Event
	
	if NewSignal then
		T.ValueChanged = NewSignal
	end
	function T:SetValue(p12)
		-- upvalues: FFlagUIScaleEngineOptions (upval), setCurrentStep (copy), EnabledSteps (ref)
		if FFlagUIScaleEngineOptions then
			setCurrentStep(p12, EnabledSteps ~= nil)
		else
			setCurrentStep(p12)
		end
	end
	
	function T:GetValue()
		-- upvalues: CurrentStep1 (ref)
		return CurrentStep1
	end
	
	function T:SetEnabledSteps(Value)
		-- upvalues: FFlagUIScaleEngineOptions (upval), EnabledSteps (ref), T (copy), ThemeModule (upval), Number (copy), Selectable (ref), CurrentStep1 (ref), VRService (upval), hideSelection (copy), showSelection (copy), Parent1 (copy), Parent2 (copy), updateEnabledArrows (copy)
		if not FFlagUIScaleEngineOptions then return end
		EnabledSteps = Value
		
		for i, Step in T.Steps do
			local Filler = Step:FindFirstChild("Filler")
			
			if Filler then
				local UICorner = Step:FindFirstChildOfClass("UICorner")
				UICorner.TopLeftRadius = if i == 1 then ThemeModule.DefaultCornerRadius else UDim.new(0, 0)
				UICorner.BottomLeftRadius = UICorner.TopLeftRadius
				UICorner.TopRightRadius = if i == Number then ThemeModule.DefaultCornerRadius else UDim.new(0, 0)
				UICorner.BottomRightRadius = UICorner.TopRightRadius
				Filler:Destroy()
			end
			local Entry = Selectable and Value[i]
			Step.BackgroundTransparency = if Value[i] or i == CurrentStep1 then 0 else 0.8
			Step.Active = VRService.VREnabled and Entry
			Step.Selectable = VRService.VREnabled and Entry
		end
		hideSelection()
		showSelection()
		updateEnabledArrows()
	end
	
	function T:SetInteractable(Value)
		-- upvalues: v3 (ref), Selectable (ref), T (copy), hideSelection (copy), showSelection (copy)
		v3 = 0
		Selectable = Value
		T.SliderFrame.Selectable = Value
		
		if Selectable then
			showSelection()
		else
			hideSelection()
		end
	end
	
	function T:SetZIndex(ZIndex)
		-- upvalues: Parent1 (copy), Parent2 (copy), v6 (copy), v7 (copy), T (copy)
		Parent1.ZIndex = ZIndex
		Parent2.ZIndex = ZIndex
		v6.ZIndex = ZIndex
		v7.ZIndex = ZIndex
		
		for i = 1, #T.Steps do
			T.Steps[i].ZIndex = ZIndex
		end
	end
	
	function T:SetMinStep(Value: number)
		-- upvalues: Number (copy), MinStep (ref), CurrentStep1 (ref), Parent1 (copy), Parent2 (copy)
		if Value >= 0 and Value <= Number then
			MinStep = Value
		end
		if CurrentStep1 <= MinStep then
			CurrentStep1 = MinStep
			Parent1.Visible = false
		end
		if Number <= CurrentStep1 then
			CurrentStep1 = Number
			Parent2.Visible = false
		end
	end
	
	Parent1.InputBegan:Connect(function(Input)
		-- upvalues: mouseDownFunc (copy), CurrentStep1 (ref)
		mouseDownFunc(Input, CurrentStep1 - 1, true)
	end)
	Parent1.InputEnded:Connect(function(Input)
		-- upvalues: Selectable (ref), v3 (ref), isActivateEvent (copy)
		if not Selectable then return end
		if isActivateEvent(Input) then
			v3 = 0
		end
	end)
	Parent2.InputBegan:Connect(function(Input)
		-- upvalues: mouseDownFunc (copy), CurrentStep1 (ref)
		mouseDownFunc(Input, CurrentStep1 + 1, true)
	end)
	Parent2.InputEnded:Connect(function(Input)
		-- upvalues: Selectable (ref), v3 (ref), isActivateEvent (copy)
		if not Selectable then return end
		if isActivateEvent(Input) then
			v3 = 0
		end
	end)
	
	local function onVREnabled(p12)
		-- upvalues: VRService (upval), Parent1 (copy), Selectable (ref), Parent2 (copy), T (copy), Number (copy), FFlagUIScaleEngineOptions (upval), EnabledSteps (ref)
		if p12 ~= "VREnabled" then return end
		if VRService.VREnabled then
			Parent1.Selectable = Selectable
			Parent2.Selectable = Selectable
			T.SliderFrame.Selectable = Selectable
			
			for i = 1, Number do
				if FFlagUIScaleEngineOptions and EnabledSteps then
					local EnabledStep = Selectable and EnabledSteps[i]
					T.Steps[i].Selectable = EnabledStep
					T.Steps[i].Active = EnabledStep
				else
					T.Steps[i].Selectable = Selectable
					T.Steps[i].Active = Selectable
				end
			end
		else
			Parent1.Selectable = false
			Parent2.Selectable = false
			T.SliderFrame.Selectable = Selectable
			
			for i1 = 1, Number do
				T.Steps[i1].Selectable = false
				T.Steps[i1].Active = false
			end
		end
	end
	
	VRService.Changed:Connect(onVREnabled)
	onVREnabled("VREnabled")
	
	for i = 1, Number do
		T.Steps[i].InputBegan:Connect(function(Input)
			-- upvalues: mouseDownFunc (copy), i (copy)
			mouseDownFunc(Input, i)
		end)
		T.Steps[i].InputEnded:Connect(function(Input)
			-- upvalues: Selectable (ref), v3 (ref), isActivateEvent (copy)
			if not Selectable then return end
			if isActivateEvent(Input) then
				v3 = 0
			end
		end)
	end
	T.SliderFrame.InputBegan:Connect(function(Input)
		-- upvalues: VRService (upval), GuiService (upval), T (copy), mouseDownFunc (copy), CurrentStep1 (ref)
		if VRService.VREnabled then
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(T.SliderFrame.Parent) then return end
		end
		mouseDownFunc(Input, CurrentStep1)
	end)
	T.SliderFrame.InputEnded:Connect(function(Input)
		-- upvalues: VRService (upval), GuiService (upval), T (copy), Selectable (ref), v3 (ref), isActivateEvent (copy)
		if VRService.VREnabled then
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(T.SliderFrame.Parent) then return end
		end
		if not Selectable then return end
		if isActivateEvent(Input) then
			v3 = 0
		end
	end)
	
	local function v253()
		-- upvalues: CurrentTime (ref), setCurrentStep (copy), CurrentStep1 (ref), v3 (ref)
		if CurrentTime == nil then return end
		if tick() - CurrentTime >= 0.2 then
			setCurrentStep(CurrentStep1 + v3)
		end
	end
	
	local v8 = true
	local Map = {
		[Enum.KeyCode.Thumbstick1] = true,
		[Enum.KeyCode.DPadLeft] = -1,
		[Enum.KeyCode.DPadRight] = 1,
		[Enum.KeyCode.Left] = -1,
		[Enum.KeyCode.Right] = 1,
		[Enum.KeyCode.A] = -1,
		[Enum.KeyCode.D] = 1,
		[Enum.KeyCode.ButtonA] = true
	}
	UserInputService.InputBegan:Connect(function(Input)
		-- upvalues: Selectable (ref), v8 (ref), GuiService (upval), T (copy), FFlagUIScaleSliderImprovementsModule (upval), NoVREnabled (ref), Map (copy), v4 (ref), Flag (ref), NewSignal (copy), CurrentStep1 (ref), ValueChanged (copy), v3 (ref), setCurrentStep (copy), endDeferredValueChanged (copy)
		if not Selectable then return end
		if not v8 then return end
		if Input.UserInputType ~= Enum.UserInputType.Gamepad1 and Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(T.SliderFrame.Parent) then return end
		if FFlagUIScaleSliderImprovementsModule and NoVREnabled and Map[Input.KeyCode] then
			endDeferredValueChanged()
		end
		if Map[Input.KeyCode] == -1 then
			v3 = -1
			setCurrentStep(CurrentStep1 - 1)
			
			return
		end
		if Map[Input.KeyCode] == 1 then
			v3 = 1
			setCurrentStep(CurrentStep1 + 1)
		end
	end)
	UserInputService.InputEnded:Connect(function(Input)
		-- upvalues: Selectable (ref), GuiService (upval), T (copy), Map (copy), v3 (ref)
		if not Selectable then return end
		if Input.UserInputType ~= Enum.UserInputType.Gamepad1 and Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(T.SliderFrame.Parent) then return end
		if Map[Input.KeyCode] then
			v3 = 0
		end
	end)
	UserInputService.InputChanged:Connect(function(Input)
		-- upvalues: Selectable (ref), v3 (ref), v8 (ref), GuiService (upval), T (copy), setCurrentStep (copy), CurrentStep1 (ref)
		if not Selectable then
			v3 = 0
			
			return
		end
		if not v8 then
			v3 = 0
			
			return
		end
		if Input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(T.SliderFrame.Parent) then return end
		if Input.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end
		if Input.Position.X > 0.8 and Input.Delta.X > 0 and v3 ~= 1 then
			v3 = 1
			setCurrentStep(CurrentStep1 + 1)
			
			return
		end
		if Input.Position.X < -0.8 and Input.Delta.X < 0 and v3 ~= -1 then
			v3 = -1
			setCurrentStep(CurrentStep1 - 1)
			
			return
		end
		if math.abs(Input.Position.X) < 0.8 then
			v3 = 0
		end
	end)
	local Flag1 = false
	GuiService.Changed:Connect(function(p13)
		-- upvalues: GuiService (upval), T (copy), Flag1 (ref), CurrentTime (ref), RunService (upval), Guid (copy), v253 (copy)
		if p13 ~= "SelectedCoreObject" then return end
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject and SelectedCoreObject:IsDescendantOf(T.SliderFrame.Parent) then
			if not Flag1 then
				Flag1 = true
				CurrentTime = tick()
				RunService:BindToRenderStep(Guid, Enum.RenderPriority.Input.Value + 1, v253)
			end
		elseif Flag1 then
			Flag1 = false
			RunService:UnbindFromRenderStep(Guid)
		end
	end)
	T.SliderFrame.AncestryChanged:Connect(function(_, NewParent)
		-- upvalues: v8 (ref)
		v8 = NewParent
	end)
	setCurrentStep(CurrentStep1)
	
	return T
end

local YOffset: number = if NoFFlagResponsiveUnitsDeprecateTenFoot then 90 else 50
local Totals = {}

local function AddNewRow(Key, Text, p13, p14, p15, p16: number, Text1, p17, p18, Interactable)
	-- upvalues: Totals (copy), CreateFunction (copy), YOffset (ref), SelectionImageObject (copy), ThemeModule (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), GuiService (copy), T (copy), CreateNewSlider (copy), CreateSelector (copy), CreateDropDown (copy), VRService (copy), UserInputService (copy), CoreGui (copy), isPortrait (copy), usesSelectedObject (copy)
	local YOffset1 = 0
	local IsNotTextBox = p13 ~= "TextBox"
	
	if Totals[Key] then
		YOffset1 = Totals[Key]
	end
	local Parent = nil
	Parent = CreateFunction("ImageButton")({
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
		ImageTransparency = 1,
		Active = false,
		AutoButtonColor = false,
		ZIndex = 2,
		Selectable = false,
		Name = Text .. "Frame",
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(2, 2, 18, 18),
		Size = UDim2.new(1, 0, 0, YOffset),
		AutomaticSize = if Text1 or p17 or p18 then Enum.AutomaticSize.Y else nil,
		Position = UDim2.new(0, 0, 0, YOffset1),
		SelectionImageObject = SelectionImageObject,
		Parent = Key.Page
	})
	Parent.BackgroundColor3 = ThemeModule.color("RowFrameBackground")
	Parent.ImageColor3 = Parent.BackgroundColor3
	CreateFunction("UICorner")({
		CornerRadius = ThemeModule.DefaultCornerRadius,
		Parent = Parent
	})
	
	if Parent and p16 then
		Parent.Position = UDim2.new(Parent.Position.X.Scale, Parent.Position.X.Offset, Parent.Position.Y.Scale, Parent.Position.Y.Offset + p16)
	end
	local Label = nil
	
	if Text1 then
		local Parent1 = CreateFunction("Frame")({
			BackgroundTransparency = 1,
			Name = Text .. "RowLabelAndDescriptionFrame",
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(0.4, -20, 0, 50),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = Parent
		})
		Label = CreateFunction("TextLabel")({
			BackgroundTransparency = 1,
			TextWrapped = true,
			ZIndex = 2,
			LayoutOrder = 1,
			Name = Text .. "Label",
			Text = Text,
			Font = ThemeModule.font(Enum.Font.SourceSansBold, "UtilityRow"),
			TextSize = ThemeModule.textSize(16, "UtilityRow"),
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = Parent1
		})
		CreateFunction("TextLabel")({
			TextTransparency = 0.25,
			TextWrapped = true,
			BackgroundTransparency = 1,
			ZIndex = 2,
			LayoutOrder = 2,
			Name = Text .. "Description",
			Text = Text1,
			Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityRow"),
			TextSize = ThemeModule.textSize(18, "UtilityRow"),
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = Parent1
		})
		CreateFunction("UIListLayout")({
			Name = Text .. "UIListLayout",
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
			Parent = Parent1
		})
		CreateFunction("UIPadding")({
			Name = Text .. "UIListLayout",
			PaddingBottom = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 10),
			Parent = Parent1
		})
	else
		Label = CreateFunction("TextLabel")({
			TextWrapped = true,
			BackgroundTransparency = 1,
			ZIndex = 2,
			Name = Text .. "Label",
			Text = Text,
			Font = ThemeModule.font(Enum.Font.SourceSansBold, "UtilityRow"),
			TextSize = ThemeModule.textSize(16, "UtilityRow"),
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(0.4, -20, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			Parent = Parent
		})
		CreateFunction("UIPadding")({
			Name = Text .. "UIPadding",
			PaddingBottom = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 10),
			Parent = Label
		})
	end
	if not IsNotTextBox then
		Label.Text = ""
	end
	local function onResized(_, p19) --[[ Line: 2729 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Label (ref), ThemeModule (upval), NoFFlagResponsiveUnitsDeprecateTenFoot (upval)
		if p19 then
			Label.TextSize = ThemeModule.textSize(16, "UtilityRow")
		else
			Label.TextSize = NoFFlagResponsiveUnitsDeprecateTenFoot and ThemeModule.textSize(36) or ThemeModule.textSize(24, "UtilityText")
		end
	end
	
	local _ = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	onResized(nil, isPortrait())
	T[Parent] = onResized
	local _ = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	onResized(nil, isPortrait())
	local DropDownFrame = nil
	local Config = nil
	
	if p13 == "Slider" then
		Config = CreateNewSlider(p14, p15, nil, p17, p18)
		Config.SliderFrame.Parent = Parent
		DropDownFrame = Config.SliderFrame
	elseif p13 == "Selector" then
		Config = CreateSelector(p14, p15)
		Config.SelectorFrame.Parent = Parent
		DropDownFrame = Config.SelectorFrame
	elseif p13 == "DropDown" then
		Config = CreateDropDown(p14, p15, Key.HubRef)
		Config.DropDownFrame.Parent = Parent
		DropDownFrame = Config.DropDownFrame
	elseif p13 == "TextBox" then
		local SelectionImageObject1 = CreateFunction("ImageLabel")({ Image = "", BackgroundTransparency = 1 })
		Config = { HubRef = nil }
		local TextBox = CreateFunction("TextBox")({
			BorderSizePixel = 0,
			TextWrapped = true,
			ZIndex = 2,
			ClearTextOnFocus = false,
			AnchorPoint = Vector2.new(1, 0.5),
			Size = UDim2.new(0.6, 0, 1, 0),
			Position = UDim2.new(1, 0, 0.5, 0),
			Text = Text,
			TextColor3 = Color3.fromRGB(49, 49, 49),
			BackgroundTransparency = ThemeModule.transparency("ControlInputBackground", 0.5),
			TextYAlignment = Enum.TextYAlignment.Top,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityText"),
			TextSize = ThemeModule.textSize(24, "UtilityText"),
			SelectionImageObject = SelectionImageObject1,
			Interactable = Interactable,
			Parent = Parent
		})
		DropDownFrame = TextBox
		TextBox.Focused:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), TextBox (copy), Text (copy), usesSelectedObject (upval)
			if usesSelectedObject() then
				GuiService.SelectedCoreObject = TextBox
			end
			if TextBox.Text == Text then
				TextBox.Text = ""
			end
		end)
		
		if p16 then
			TextBox.Position = UDim2.new(TextBox.Position.X.Scale, TextBox.Position.X.Offset, TextBox.Position.Y.Scale, TextBox.Position.Y.Offset + p16)
		end
		DropDownFrame.SelectionGained:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), TextBox (copy), ThemeModule (upval), Config (ref), DropDownFrame (ref), usesSelectedObject (upval)
			if usesSelectedObject() then
				TextBox.BackgroundTransparency = ThemeModule.transparency("ControlInputBackground", 0.1)
				
				if Config.HubRef then
					Config.HubRef:ScrollToFrame(DropDownFrame)
				end
			end
		end)
		DropDownFrame.SelectionLost:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), TextBox (copy), ThemeModule (upval), usesSelectedObject (upval)
			if usesSelectedObject() then
				TextBox.BackgroundTransparency = ThemeModule.transparency("ControlInputBackground", 0.5)
			end
		end)
		
		local function processInput(Input)
			-- upvalues: GuiService (upval), DropDownFrame (ref), TextBox (copy)
			if Input.UserInputState == Enum.UserInputState.Begin and Input.KeyCode == Enum.KeyCode.Return and GuiService.SelectedCoreObject == DropDownFrame then
				TextBox:CaptureFocus()
			end
		end
		
		TextBox.MouseEnter:Connect(function()
			-- upvalues: CoreGui (upval), DropDownFrame (ref), VRService (upval), UserInputService (upval), Key (copy), GuiService (upval), usesSelectedObject (upval)
			local DropDownFullscreenFrame = CoreGui.RobloxGui:FindFirstChild("DropDownFullscreenFrame")
			
			if DropDownFullscreenFrame and DropDownFullscreenFrame.Visible then return end
			local SelectedCoreObject = DropDownFrame
			
			if SelectedCoreObject and SelectedCoreObject.Visible and SelectedCoreObject.ZIndex > 1 and (usesSelectedObject() and Key.Active) then
				GuiService.SelectedCoreObject = SelectedCoreObject
			end
		end)
		UserInputService.InputBegan:Connect(processInput)
	elseif p13 == "TextEntry" then
		local SelectionImageObject2 = CreateFunction("ImageLabel")({ Image = "", BackgroundTransparency = 1 })
		Config = { HubRef = nil }
		local TextBox1 = CreateFunction("TextBox")({
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			TextWrapped = false,
			ZIndex = 2,
			ClearTextOnFocus = false,
			AnchorPoint = Vector2.new(1, 0.5),
			Size = UDim2.new(0.4, -10, 0, 40),
			Position = UDim2.new(1, 0, 0.5, 0),
			Text = Text,
			TextColor3 = Color3.fromRGB(178, 178, 178),
			TextYAlignment = Enum.TextYAlignment.Center,
			TextXAlignment = Enum.TextXAlignment.Center,
			Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityText"),
			TextSize = ThemeModule.textSize(24, "UtilityText"),
			SelectionImageObject = SelectionImageObject2,
			Parent = Parent
		})
		DropDownFrame = TextBox1
		TextBox1.Focused:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), GuiService (upval), TextBox1 (copy), Text (copy), usesSelectedObject (upval)
			if usesSelectedObject() then
				GuiService.SelectedCoreObject = TextBox1
			end
			if TextBox1.Text == Text then
				TextBox1.Text = ""
			end
		end)
		
		if p16 then
			TextBox1.Position = UDim2.new(TextBox1.Position.X.Scale, TextBox1.Position.X.Offset, TextBox1.Position.Y.Scale, TextBox1.Position.Y.Offset + p16)
		end
		DropDownFrame.SelectionGained:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), TextBox1 (copy), Config (ref), DropDownFrame (ref), usesSelectedObject (upval)
			if usesSelectedObject() then
				TextBox1.BackgroundTransparency = 0.8
				
				if Config.HubRef then
					Config.HubRef:ScrollToFrame(DropDownFrame)
				end
			end
		end)
		DropDownFrame.SelectionLost:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), TextBox1 (copy), usesSelectedObject (upval)
			if usesSelectedObject() then
				TextBox1.BackgroundTransparency = 1
			end
		end)
		
		local function processInput(Input)
			-- upvalues: GuiService (upval), DropDownFrame (ref), TextBox1 (copy)
			if Input.UserInputState == Enum.UserInputState.Begin and Input.KeyCode == Enum.KeyCode.Return and GuiService.SelectedCoreObject == DropDownFrame then
				TextBox1:CaptureFocus()
			end
		end
		
		Parent.MouseEnter:Connect(function()
			-- upvalues: CoreGui (upval), DropDownFrame (ref), VRService (upval), UserInputService (upval), Key (copy), GuiService (upval), usesSelectedObject (upval)
			local DropDownFullscreenFrame = CoreGui.RobloxGui:FindFirstChild("DropDownFullscreenFrame")
			
			if DropDownFullscreenFrame and DropDownFullscreenFrame.Visible then return end
			local SelectedCoreObject = DropDownFrame
			
			if SelectedCoreObject and SelectedCoreObject.Visible and SelectedCoreObject.ZIndex > 1 and (usesSelectedObject() and Key.Active) then
				GuiService.SelectedCoreObject = SelectedCoreObject
			end
		end)
		
		function Config:SetZIndex(ZIndex)
			-- upvalues: TextBox1 (copy)
			TextBox1.ZIndex = ZIndex
		end
		
		function Config:SetInteractable(Selectable)
			-- upvalues: TextBox1 (copy)
			TextBox1.Selectable = Selectable
			
			if Selectable then
				TextBox1.TextColor3 = Color3.fromRGB(178, 178, 178)
				TextBox1.ZIndex = 2
			else
				TextBox1.TextColor3 = Color3.fromRGB(49, 49, 49)
				TextBox1.ZIndex = 1
			end
		end
		
		function Config:SetValue(Text)
			-- upvalues: TextBox1 (copy)
			TextBox1.Text = Text
		end
		
		local ValueChanged = Instance.new("BindableEvent")
		ValueChanged.Name = "ValueChanged"
		TextBox1.FocusLost:Connect(function()
			-- upvalues: ValueChanged (copy), TextBox1 (copy)
			ValueChanged:Fire(TextBox1.Text)
		end)
		Config.ValueChanged = ValueChanged.Event
		UserInputService.InputBegan:Connect(processInput)
	end
	Config.Name = Text .. "ValueChanger"
	local SetAutoLocalizeFunction = Config.SetAutoLocalize
	
	function Config.SetAutoLocalize(p19, AutoLocalize)
		-- upvalues: Parent (ref), SetAutoLocalizeFunction (copy)
		Parent.AutoLocalize = AutoLocalize
		
		if SetAutoLocalizeFunction then
			SetAutoLocalizeFunction(p19, AutoLocalize)
		end
	end
	
	local NewYOffset = YOffset1 + YOffset
	
	if p16 then
		NewYOffset += p16
	end
	Totals[Key] = NewYOffset
	
	if IsNotTextBox then
		Parent.MouseEnter:Connect(function()
			-- upvalues: CoreGui (upval), Config (ref), VRService (upval), UserInputService (upval), Key (copy), GuiService (upval), usesSelectedObject (upval)
			local DropDownFullscreenFrame = CoreGui.RobloxGui:FindFirstChild("DropDownFullscreenFrame")
			
			if DropDownFullscreenFrame and DropDownFullscreenFrame.Visible then return end
			local SliderFrame = Config.SliderFrame or Config.SliderFrame or Config.DropDownFrame or Config.SelectorFrame
			
			if SliderFrame and SliderFrame.Visible and SliderFrame.ZIndex > 1 and (usesSelectedObject() and Key.Active) then
				GuiService.SelectedCoreObject = SliderFrame
			end
		end)
		VRService.Changed:Connect(function(p19)
			-- upvalues: VRService (upval), Parent (ref), DropDownFrame (ref), GuiService (upval), ThemeModule (upval)
			if p19 == "VREnabled" then
				if VRService.VREnabled then
					Parent.Selectable = true
					Parent.Active = true
					DropDownFrame.Active = true
					GuiService.Changed:Connect(function(p20)
						-- upvalues: GuiService (upval), Parent (upval), ThemeModule (upval)
						if p20 == "SelectedCoreObject" then
							local SelectedCoreObject = GuiService.SelectedCoreObject
							
							if SelectedCoreObject and (SelectedCoreObject == Parent or SelectedCoreObject:IsDescendantOf(Parent)) then
								Parent.ImageTransparency = ThemeModule.transparency("RowFrameBackground", 0.5)
								Parent.BackgroundTransparency = 1
								
								return
							end
							Parent.ImageTransparency = 1
							Parent.BackgroundTransparency = 1
						end
					end)
				else
					Parent.Selectable = false
					Parent.Active = false
				end
			end
		end)
		
		if VRService.VREnabled then
			Parent.Selectable = true
			Parent.Active = true
			DropDownFrame.Active = true
			GuiService.Changed:Connect(function(p19)
				-- upvalues: GuiService (upval), Parent (ref), ThemeModule (upval)
				if p19 == "SelectedCoreObject" then
					local SelectedCoreObject = GuiService.SelectedCoreObject
					
					if SelectedCoreObject and (SelectedCoreObject == Parent or SelectedCoreObject:IsDescendantOf(Parent)) then
						Parent.ImageTransparency = ThemeModule.transparency("RowFrameBackground", 0.5)
						Parent.BackgroundTransparency = 1
						
						return
					end
					Parent.ImageTransparency = 1
					Parent.BackgroundTransparency = 1
				end
			end)
		else
			Parent.Selectable = false
			Parent.Active = false
		end
		DropDownFrame.SelectionGained:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), Parent (ref), ThemeModule (upval), Config (ref), usesSelectedObject (upval)
			if usesSelectedObject() then
				if VRService.VREnabled then
					Parent.ImageTransparency = 0.5
					Parent.BackgroundTransparency = 1
				else
					Parent.ImageTransparency = 1
					Parent.BackgroundTransparency = ThemeModule.transparency("RowFrameBackground", 0.5)
				end
				if Config.HubRef then
					Config.HubRef:ScrollToFrame(Parent)
				end
			end
		end)
		DropDownFrame.SelectionLost:Connect(function()
			-- upvalues: VRService (upval), UserInputService (upval), Parent (ref), usesSelectedObject (upval)
			if usesSelectedObject() then
				Parent.ImageTransparency = 1
				Parent.BackgroundTransparency = 1
			end
		end)
	end
	Key:AddRow(Parent, Label, Config, p16, false)
	Config.Selection = DropDownFrame
	
	return Parent, Label, Config
end

local function AddNewRowObject(Key, Text, Gui, p13, p14, Text1)
	-- upvalues: Totals (copy), CreateFunction (copy), YOffset (ref), SelectionImageObject (copy), ThemeModule (copy), FFlagEnablePioneerIGMAccountSectionModule (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), T (copy), GuiService (copy), VRService (copy), isPortrait (copy)
	local Total = if Totals[Key] then Totals[Key] else 0
	local Image = CreateFunction("ImageButton")({
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
		ImageTransparency = 1,
		Active = false,
		AutoButtonColor = false,
		ZIndex = 2,
		Selectable = false,
		Name = Text .. "Frame",
		AutomaticSize = Enum.AutomaticSize.Y,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 10, 10),
		Size = UDim2.new(1, 0, 0, YOffset),
		Position = UDim2.new(0, 0, 0, Total),
		SelectionImageObject = SelectionImageObject,
		Parent = Key.Page
	})
	Image.BackgroundColor3 = ThemeModule.color("RowFrameBackground")
	Image.ImageColor3 = Image.BackgroundColor3
	Image.SelectionGained:Connect(function()
		-- upvalues: Image (copy), ThemeModule (upval)
		Image.BackgroundTransparency = ThemeModule.transparency("RowFrameBackground", 0.5)
	end)
	Image.SelectionLost:Connect(function()
		-- upvalues: Image (copy)
		Image.BackgroundTransparency = 1
	end)
	CreateFunction("UICorner")({
		CornerRadius = ThemeModule.DefaultCornerRadius,
		Parent = Image
	})
	local Label = nil
	
	if FFlagEnablePioneerIGMAccountSectionModule and Text1 then
		local Parent = CreateFunction("Frame")({
			BackgroundTransparency = 1,
			Name = Text .. "RowLabelAndDescriptionFrame",
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(0.4, -20, 0, 50),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = Image
		})
		Label = CreateFunction("TextLabel")({
			BackgroundTransparency = 1,
			TextWrapped = true,
			ZIndex = 2,
			LayoutOrder = 1,
			Name = Text .. "Label",
			Text = Text,
			Font = ThemeModule.font(Enum.Font.SourceSansBold, "UtilityRow"),
			TextSize = ThemeModule.textSize(16, "UtilityRow"),
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = Parent
		})
		CreateFunction("TextLabel")({
			TextTransparency = 0.25,
			TextWrapped = true,
			BackgroundTransparency = 1,
			ZIndex = 2,
			LayoutOrder = 2,
			Name = Text .. "Description",
			Text = Text1,
			Font = ThemeModule.font(Enum.Font.SourceSans, "UtilityRow"),
			TextSize = ThemeModule.textSize(18, "UtilityRow"),
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = Parent
		})
		CreateFunction("UIListLayout")({
			Name = Text .. "UIListLayout",
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
			Parent = Parent
		})
		CreateFunction("UIPadding")({
			Name = Text .. "UIPadding",
			PaddingBottom = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 10),
			Parent = Parent
		})
	else
		Label = CreateFunction("TextLabel")({
			TextWrapped = true,
			BackgroundTransparency = 1,
			ZIndex = 2,
			Name = Text .. "Label",
			Text = Text,
			Font = ThemeModule.font(Enum.Font.SourceSansBold, "UtilityRow"),
			TextSize = ThemeModule.textSize(16, "UtilityRow"),
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(0.4, -20, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			Parent = Image
		})
		CreateFunction("UIPadding")({
			Name = Text .. "UIPadding",
			PaddingBottom = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 10),
			Parent = Label
		})
	end
	local function onResized(_, p15)
		-- upvalues: p14 (copy), Label (ref), ThemeModule (upval), NoFFlagResponsiveUnitsDeprecateTenFoot (upval)
		if p14 then
			UDim2.new(0, 200, 1, 0)
		end
		if p15 then
			Label.TextSize = ThemeModule.textSize(16, "UtilityRow")
		else
			Label.TextSize = NoFFlagResponsiveUnitsDeprecateTenFoot and ThemeModule.textSize(36) or ThemeModule.textSize(24, "UtilityText")
		end
	end
	
	T[Image] = onResized
	local _Vector2 = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	onResized(_Vector2, isPortrait())
	
	if p13 then
		Image.Position = UDim2.new(Image.Position.X.Scale, Image.Position.X.Offset, Image.Position.Y.Scale, Image.Position.Y.Offset + p13)
	end
	local NewTotal = Total + YOffset
	
	if p13 then
		NewTotal += p13
	end
	Totals[Key] = NewTotal
	Image.MouseEnter:Connect(function()
		-- upvalues: Image (copy), GuiService (upval)
		if Image.Visible then
			GuiService.SelectedCoreObject = Image
		end
	end)
	Gui.SelectionImageObject = SelectionImageObject
	Gui.SelectionGained:Connect(function()
		-- upvalues: VRService (upval), Image (copy), ThemeModule (upval)
		if VRService.VREnabled then
			Image.ImageTransparency = ThemeModule.transparency("RowFrameBackground", 0.5)
			Image.BackgroundTransparency = 1
		else
			Image.ImageTransparency = 1
			Image.BackgroundTransparency = ThemeModule.transparency("RowFrameBackground", 0.5)
		end
	end)
	Gui.SelectionLost:Connect(function()
		-- upvalues: Image (copy)
		Image.ImageTransparency = 1
		Image.BackgroundTransparency = 1
	end)
	Gui.Parent = Image
	Key:AddRow(Image, Label, Gui, p13, true)
	
	return Image
end

local function isUsingGamepad() --[[ Line: 3335 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Set (copy), UserInputService (copy)
	return Set[UserInputService:GetLastInputType()] or false
end

local Module = {
	GetEaseLinear = function(_)
		-- upvalues: Linear (copy)
		return Linear
	end,
	GetEaseOutQuad = function(_)
		-- upvalues: EaseOutQuad (copy)
		return EaseOutQuad
	end,
	GetEaseInOutQuad = function(_)
		-- upvalues: EaseInOutQuad (copy)
		return EaseInOutQuad
	end,
	CreateNewSlider = function(_, p13, p14, MinStep, p15, p16)
		-- upvalues: CreateNewSlider (copy)
		return CreateNewSlider(p13, p14, MinStep, p15, p16)
	end,
	CreateNewSelector = function(_, p13, p14)
		-- upvalues: CreateSelector (copy)
		return (CreateSelector(p13, p14))
	end,
	CreateNewDropDown = function(_, p13, p14)
		-- upvalues: CreateDropDown (copy)
		return (CreateDropDown(p13, p14, nil))
	end,
	AddNewRow = function(_, p13, p14, p15, p16, p17, p18, p19, p20, p21, Interactable)
		-- upvalues: AddNewRow (copy)
		return AddNewRow(p13, p14, p15, p16, p17, p18, p19, p20, p21, Interactable)
	end,
	AddNewRowObject = function(_, p13, p14, p15, p16, p17, p18)
		-- upvalues: AddNewRowObject (copy)
		return (AddNewRowObject(p13, p14, p15, p16, p17, p18))
	end,
	ShowAlert = function(_, p13, p14, p15, p16, p17)
		-- upvalues: ShowAlert (copy)
		ShowAlert(p13, p14, p15, p16, p17)
	end,
	IsSmallTouchScreen = function(_): boolean
		-- upvalues: GuiService (copy), UserInputService (copy), isSmallTouchScreen (copy)
		return isSmallTouchScreen()
	end,
	IsPortrait = function(_): boolean
		-- upvalues: GuiService (copy), isPortrait (copy)
		return isPortrait()
	end,
	IsUsingGamepad = function(_)
		-- upvalues: Set (copy), UserInputService (copy), isUsingGamepad (copy)
		return isUsingGamepad()
	end,
	MakeStyledButton = function(_, p13, p14, p15, p16, p17, p18)
		-- upvalues: MakeButton (copy)
		return MakeButton(p13, p14, p15, p16, p17, p18)
	end,
	MakeStyledImageButton = function(_, p13, Image, p14, Size, p15, p16, p17, p18)
		-- upvalues: MakeImageButton (copy)
		return MakeImageButton(p13, Image, p14, Size, p15, p16, p17, p18)
	end,
	AddButtonRow = function(_, p13, p14, p15, p16, p17, p18)
		-- upvalues: AddButtonRow (copy)
		return AddButtonRow(p13, p14, p15, p16, p17, p18)
	end,
	MakeFocusState = function(_, p13, ActionName)
		-- upvalues: MakeRoundedRectFocusState (copy)
		return MakeRoundedRectFocusState(p13, ActionName)
	end,
	CreateSignal = function(_)
		-- upvalues: CreateSignal (copy)
		return (CreateSignal())
	end,
	UsesSelectedObject = function(_)
		-- upvalues: VRService (copy), UserInputService (copy), usesSelectedObject (copy)
		return usesSelectedObject()
	end,
	TweenProperty = function(_, p13, p14, p15, p16, p17, p18, p19)
		return PropertyTweener(p13, p14, p15, p16, p17, p18, p19)
	end,
	OnResized = function(_, p13, p14)
		-- upvalues: addOnResizedCallback (copy)
		return addOnResizedCallback(p13, p14)
	end
}

function Module:FireOnResized()
	-- upvalues: GuiService (copy), Module (copy), T (copy)
	local _Vector2 = if _G.__TESTEZ_RUNNING_TEST__ then Vector2.new(1024, 1024) else GuiService:GetHardwareSafeViewport()
	local IsPortrait = Module:IsPortrait()
	
	for _, Value in pairs(T) do
		Value(_Vector2, IsPortrait)
	end
end

function Module:Lerp(A: number, Scale, Scale1)
	return (1 - A) * Scale + A * Scale1
end

function Module:Round(Value: number): number
	return Value % 1 >= 0.5 and math.ceil(Value) or math.floor(Value)
end

function Module:IsExperienceOlderThanOneWeek(p13): boolean
	-- upvalues: Workspace (copy)
	if p13 ~= nil and p13.Created ~= nil then
		local UnixTimestampMillis = DateTime.fromIsoDate(p13.Created).UnixTimestampMillis
		
		if Workspace:GetServerTimeNow() * 1000 - UnixTimestampMillis > 604800000 then
			return true
		end
	end
	return false
end

return Module