-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 32.5ms ]]

local RunService = game:GetService("RunService")
local _ = game:GetService("UserInputService")
local _ = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local ContextActionService = game:GetService("ContextActionService")
local _ = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local CorePackages = game:GetService("CorePackages")
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local _Color3 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local _Color3_1 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local _Color3_2 = Color3.new(0, 0.6352941176470588, 1)
local _Color3_3 = Color3.new(0, 0.6352941176470588, 1)
local _Color3_4 = Color3.new(1, 1, 1)
local SymW8W24Speaker = HttpService:JSONDecode("[\n  [\n    {\n      \"a\": 7,\n      \"w\": 0.8\n    },\n    \"*\",\n    \"Q\",\n    \"W\",\n    \"E\",\n    \"R\",\n    \"T\",\n    \"Y\",\n    \"U\",\n    \"I\",\n    \"O\",\n    \"P\",\n    {\n      \"w\": 1.8\n    },\n    \"Delete\"\n  ],\n  [\n    {\n      \"w\": 1.6\n    },\n    \"Caps\",\n    \"A\",\n    \"S\",\n    \"D\",\n    \"F\",\n    \"G\",\n    \"H\",\n    \"J\",\n    \"K\",\n    \"L\",\n    \"?\",\n    {\n      \"h\": 2,\n      \"w2\": 2.4,\n      \"h2\": 1,\n      \"x2\": -1.4,\n      \"y2\": 1\n    },\n    \"Enter\"\n  ],\n  [\n    {\n      \"w\": 2.2\n    },\n    \"Shift\",\n    \"Z\",\n    \"X\",\n    \"C\",\n    \"V\",\n    \"B\",\n    \"N\",\n    \"M\",\n    \".\"\n  ],\n  [\n    {\n      \"w\": 2.2\n    },\n    \"123/sym\",\n    {\n      \"w\": 8\n    },\n    \"\",\n    {\n      \"w\": 2.4\n    },\n    \"<Speaker>\"\n  ]\n]\n")
local W22AbcW8W24Speaker = HttpService:JSONDecode("[\n  [\n    {\n      \"a\": 7,\n      \"w\": 0.8\n    },\n    \"*\",\n    \"1\",\n    \"2\",\n    \"3\",\n    \"4\",\n    \"5\",\n    \"6\",\n    \"7\",\n    \"8\",\n    \"9\",\n    \"0\",\n    {\n      \"w\": 1.8\n    },\n    \"Delete\"\n  ],\n  [\n    {\n      \"w\": 1.6\n    },\n    \"!\",\n    \"@\",\n    \"#\",\n    \"$\",\n    \"%\",\n    \"^\",\n    \"&\",\n    \"(\",\n    \")\",\n    \"=\",\n    \"?\",\n    {\n      \"h\": 2,\n      \"w2\": 2.4,\n      \"h2\": 1,\n      \"x2\": -1.4,\n      \"y2\": 1\n    },\n    \"Enter\"\n  ],\n  [\n    {\n      \"w\": 1.2\n    },\n    \"/\",\n    \"-\",\n    \"+\",\n    \"_\",\n    \":\",\n    \";\",\n    \"'\",\n    \"\\\"\",\n    \",\",\n    \".\"\n  ],\n  [\n    {\n      \"w\": 2.2\n    },\n    \"abc\",\n    {\n      \"w\": 8\n    },\n    \"\",\n    {\n      \"w\": 2.4\n    },\n    \"<Speaker>\"\n  ]\n]\n")
local T = {}

for i, Value in pairs({
	"ASR_STATUS_OK", "ASR_STATUS_CANCELLED", "ASR_STATUS_UNKNOWN",
	"ASR_STATUS_INVALID_ARGUMENTS", "ASR_STATUS_DEADLINE_EXCEEDED",
	"ASR_STATUS_NOT_FOUND", "ASR_STATUS_ALREADY_EXISTS",
	"ASR_STATUS_PERMISSION_DENIED", "ASR_STATUS_UNAUTHENTICATED",
	"ASR_STATUS_RESOURCE_EXHAUSTED", "ASR_STATUS_FAILED_PRECONDITION",
	"ASR_STATUS_ABORTED", "ASR_STATUS_OUT_OF_RANGE", "ASR_STATUS_UNIMPLEMENTED",
	"ASR_STATUS_INTERNAL", "ASR_STATUS_UNAVAILABLE", "ASR_STATUS_DATA_LOSS",
	"ASR_STATUS_NOT_ENABLED", "ASR_STATUS_LOW_CONFIDENCE",
	"ASR_STATUS_INVALID_JSON"
}) do
	T[Value] = i - 1
end
local function tokenizeString(Text: string, Text1) --[[ Line: 223 | Recovered 1 call inlined by the compiler ]]
	local List = {}
	
	for i in string.gmatch(Text, "([^" .. Text1 .. "]+)") do
		table.insert(List, i)
	end
	return List
end

local function ConvertFontSizeEnumToInt(FontSize): string --[[ Line: 231 | Recovered 2 calls inlined by the compiler ]]
	local Match: string? = string.match(FontSize.Name, "%d+")
	
	return Match and tostring(Match) or 12
end

local function RayPlaneIntersection(Direction, p1, p2)
	local Unit = p1.unit
	local Direction1 = Direction.Unit
	local DotProduct = Unit:Dot(Direction1.Direction)
	
	if DotProduct == 0 then
		return nil
	else
		local DotProductRatio = Unit:Dot(p2 - Direction1.Origin) / DotProduct
		
		return if DotProductRatio < 0 then nil else Direction1.Origin + Direction1.Direction * DotProductRatio
	end
end

function Clamp(A: number, B: number, C: number): number
	return (math.max(A, (math.min(B, C))))
end

local function PointInGuiObject(Frame: Frame, p1, p2): boolean --[[ Line: 266 | Recovered 3 calls inlined by the compiler ]]
	local AbsolutePosition = Frame.AbsolutePosition
	local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize
	
	return AbsolutePosition.X <= p1 and p1 <= NewAbsolutePosition.X and AbsolutePosition.Y <= p2 and p2 <= NewAbsolutePosition.Y
end

local function FindAncestorOfType(Parent, ClassName)
	-- upvalues: FindAncestorOfType (copy)
	if not Parent then
		return nil
	end
	local Parent1 = Parent.Parent
	
	if Parent1 and Parent1:IsA(ClassName) then
		return Parent1
	else
		return FindAncestorOfType(Parent1, ClassName)
	end
end

local function ExtendedInstance(Parent)
	local T = {}
	setmetatable(T, {
		__index = function(_, p1)
			-- upvalues: Parent (copy)
			return Parent[p1]
		end,
		__newindex = function(_, Key, p1)
			-- upvalues: Parent (copy)
			Parent[Key] = p1
		end
	})
	
	return T
end

local function CreateVRButton(Parent)
	-- upvalues: ExtendedInstance (copy), PointInGuiObject (copy)
	local ExtendedInstanceResult = ExtendedInstance(Parent)
	rawset(ExtendedInstanceResult, "OnEnter", function(_) end)
	rawset(ExtendedInstanceResult, "OnLeave", function(_) end)
	rawset(ExtendedInstanceResult, "OnDown", function(_) end)
	rawset(ExtendedInstanceResult, "OnUp", function(_) end)
	rawset(ExtendedInstanceResult, "ContainsPoint", function(_, p1, p2): boolean
		-- upvalues: Parent (copy), PointInGuiObject (upval)
		return PointInGuiObject(Parent, p1, p2)
	end)
	rawset(ExtendedInstanceResult, "Update", function(_) end)
	
	return ExtendedInstanceResult
end

local _ = CreateFunction("ImageLabel")({
	Name = "SelectionRing",
	Image = "rbxasset://textures/ui/menu/buttonHover.png",
	BackgroundTransparency = 1,
	Size = UDim2.new(1, -6, 1, -6),
	Position = UDim2.new(0, 4, 0, 3),
	ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(47, 47, 47, 47)
})
local Map = {
	["<Speaker>"] = {
		Asset = "rbxasset://textures/ui/Keyboard/mic_icon.png",
		AspectRatio = 0.615
	}
}

local function CreateKeyboardKey(p1, Vector, Entry)
	-- upvalues: CreateFunction (copy), _Color3_4 (copy), _Color3 (copy), CreateVRButton (copy), Map (copy), _Color3_2 (copy), _Color3_1 (copy), _Color3_3 (copy), PointInGuiObject (copy)
	local Y2 = Vector.width2 and (Vector.height2 and (Vector.x2 and Vector.y2))
	local Parent = CreateFunction("ImageButton")({
		BorderSizePixel = 0,
		Image = "",
		BackgroundTransparency = 1,
		ZIndex = 1,
		Name = Entry[1],
		Position = UDim2.new(Vector.x, 0, Vector.y, 0),
		Size = UDim2.new(Vector.width, 0, Vector.height, 0)
	})
	local v1 = CreateFunction("TextLabel")({
		Name = "KeyText",
		BackgroundTransparency = 1,
		Selectable = true,
		ZIndex = 2,
		Text = Entry[#Entry],
		Position = UDim2.new(0, -10, 0, -10),
		Size = UDim2.new(1, 0, 1, 0),
		Font = Enum.Font.SourceSansBold,
		FontSize = Enum.FontSize.Size96,
		TextColor3 = _Color3_4,
		Parent = Parent
	})
	local Parent1 = CreateFunction("Frame")({
		Name = "KeyBackground",
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		Size = UDim2.new(1, -10, 1, -10),
		Position = UDim2.new(0, -5, 0, -5),
		BackgroundColor3 = _Color3,
		Parent = Parent
	})
	local v2 = CreateFunction("ImageLabel")({
		Name = "SelectionObject",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png",
		ImageTransparency = 0,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(12, 12, 52, 52)
	})
	Parent.SelectionImageObject = CreateFunction("ImageLabel")({ Visible = false })
	local Button = nil
	local Object = nil
	local v3 = nil
	local v4 = nil
	
	if Y2 then
		Button = CreateFunction("ImageButton")({
			Name = "KeyBackground",
			BackgroundTransparency = 0.3,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Position = UDim2.new(Vector.x2 / Vector.width, -5, Vector.y2 / Vector.height, -5),
			Size = UDim2.new(Vector.width2 / Vector.width, 0, Vector.height2 / Vector.height, -10),
			BackgroundColor3 = _Color3,
			SelectionImageObject = Parent.SelectionImageObject,
			Parent = Parent
		})
		
		if Vector.x2 <= 0 then
			v1.Size = Button.Size - UDim2.new(0, 10, 0, 0)
			v1.Position = Button.Position
			Button.Size -= UDim2.new(1, 0, 0, 0)
		end
		Object = CreateFunction("Frame")({
			Name = "SpecialSelectionObject",
			Size = UDim2.new(1, 0, 0.5, 0),
			Position = UDim2.new(0, 0, 0.5, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			CreateFunction("ImageLabel")({
				Name = "Borders",
				BackgroundTransparency = 1,
				Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png",
				ImageTransparency = 0,
				Position = UDim2.new(-1, 0, -1, 0),
				Size = UDim2.new(2, 0, 2, 0),
				ScaleType = Enum.ScaleType.Slice,
				SliceCenter = Rect.new(12, 12, 52, 52)
			})
		})
		v3 = Object:Clone()
		v3.Size = UDim2.new(1, 0, 0.5, 5)
		v3.Position = UDim2.new(0, 0, 0, 0)
		v3.Borders.Size = UDim2.new(1, 0, 1, 30)
		v3.Borders.Position = UDim2.new(0, 0, 0, 0)
		v4 = Object:Clone()
		v4.Size = UDim2.new(1, 5, 1, 0)
		v4.Position = UDim2.new(0, 0, 0, 0)
		v4.Borders.Size = UDim2.new(1, 30, 1, 0)
		v4.Borders.Position = UDim2.new(0, 0, 0, 0)
	end
	local VRButton = CreateVRButton(Parent)
	local Flag = false
	local Flag1 = false
	local IsByteValueBelow: boolean = #Entry == 1 and (type(Entry[1]) == "string" and (#Entry[1] == 1 and string.byte(Entry[1]) >= 65)) and string.byte(Entry[1]) <= 122
	local Frame = nil
	
	if Entry[1] and Map[Entry[1]] then
		v1.Visible = false
		Frame = CreateFunction("ImageLabel")({
			Name = "KeyIcon",
			BackgroundTransparency = 1,
			Size = UDim2.new(Map[Entry[1]].AspectRatio, -20, 1, -20),
			SizeConstraint = Enum.SizeConstraint.RelativeYY,
			Image = Map[Entry[1]].Asset,
			Parent = Parent1
		})
		Frame.Changed:connect(function(p2)
			-- upvalues: Frame (ref)
			if p2 == "AbsoluteSize" then
				Frame.Position = UDim2.new(0.5, -Frame.AbsoluteSize.X / 2, 0.5, -Frame.AbsoluteSize.Y / 2)
			end
		end)
		Frame.Position = UDim2.new(0.5, -Frame.AbsoluteSize.X / 2, 0.5, -Frame.AbsoluteSize.Y / 2)
	end
	local function onClicked()
		-- upvalues: VRButton (copy), p1 (copy), IsByteValueBelow (copy)
		local v5 = nil
		local CurrentKeyValue = VRButton:GetCurrentKeyValue()
		
		if CurrentKeyValue == "Shift" then
			p1:SetShift(not p1:GetShift())
		elseif CurrentKeyValue == "Caps" then
			p1:SetCaps(not p1:GetCaps())
		elseif CurrentKeyValue == "Enter" then
			p1:SubmitText(true, true)
		elseif CurrentKeyValue == "Delete" then
			p1:BackspaceAtCursor()
		elseif CurrentKeyValue == "123/sym" then
			p1:SetCurrentKeyset(2)
		elseif CurrentKeyValue == "abc" then
			p1:SetCurrentKeyset(1)
		elseif CurrentKeyValue == "<Speaker>" then
			p1:SetVoiceMode(true)
		else
			v5 = if CurrentKeyValue == "Tab" then "\t" else CurrentKeyValue
		end
		if v5 ~= nil then
			p1:SubmitCharacter(v5, IsByteValueBelow)
		end
	end
	
	local function setKeyColor(BackgroundColor3, p2)
		-- upvalues: Parent1 (copy), Button (ref), Y2 (copy), Object (ref), v3 (ref), v4 (ref), v2 (copy)
		Parent1.BackgroundColor3 = BackgroundColor3
		
		if Button then
			Button.BackgroundColor3 = BackgroundColor3
		end
		if Y2 then
			Object.Parent = p2 and Parent1 or nil
			v3.Parent = p2 and Parent1 or nil
			v4.Parent = p2 and Button or nil
		else
			v2.Parent = p2 and Parent1 or nil
		end
	end
	
	local function update()
		-- upvalues: VRButton (copy), Flag1 (ref), _Color3_2 (upval), Parent1 (copy), Button (ref), Y2 (copy), Object (ref), v3 (ref), v4 (ref), v2 (copy), Flag (ref), _Color3_1 (upval), p1 (copy), _Color3_3 (upval), _Color3 (upval), Frame (ref), v1 (copy)
		local CurrentKeyValue = VRButton:GetCurrentKeyValue()
		
		if Flag1 then
			Parent1.BackgroundColor3 = _Color3_2
			
			if Button then
				Button.BackgroundColor3 = _Color3_2
			end
			if Y2 then
				Object.Parent = nil
				v3.Parent = nil
				v4.Parent = nil
			else
				v2.Parent = nil
			end
		elseif Flag then
			Parent1.BackgroundColor3 = _Color3_1
			
			if Button then
				Button.BackgroundColor3 = _Color3_1
			end
			if Y2 then
				Object.Parent = Parent1 or nil
				v3.Parent = Parent1 or nil
				v4.Parent = Button or nil
			else
				v2.Parent = Parent1 or nil
			end
		elseif CurrentKeyValue == "Caps" and p1:GetCaps() then
			Parent1.BackgroundColor3 = _Color3_3
			
			if Button then
				Button.BackgroundColor3 = _Color3_3
			end
			if Y2 then
				Object.Parent = nil
				v3.Parent = nil
				v4.Parent = nil
			else
				v2.Parent = nil
			end
		elseif CurrentKeyValue == "Shift" and p1:GetShift() then
			Parent1.BackgroundColor3 = _Color3_3
			
			if Button then
				Button.BackgroundColor3 = _Color3_3
			end
			if Y2 then
				Object.Parent = nil
				v3.Parent = nil
				v4.Parent = nil
			else
				v2.Parent = nil
			end
		elseif CurrentKeyValue == "abc" then
			Parent1.BackgroundColor3 = _Color3_3
			
			if Button then
				Button.BackgroundColor3 = _Color3_3
			end
			if Y2 then
				Object.Parent = nil
				v3.Parent = nil
				v4.Parent = nil
			else
				v2.Parent = nil
			end
		else
			Parent1.BackgroundColor3 = _Color3
			
			if Button then
				Button.BackgroundColor3 = _Color3
			end
			if Y2 then
				Object.Parent = nil
				v3.Parent = nil
				v4.Parent = nil
			else
				v2.Parent = nil
			end
		end
		if Frame then
			Frame.ImageTransparency = 0.5
		end
		v1.Text = VRButton:GetCurrentKeyValue()
	end
	
	local T = {}
	rawset(VRButton, "OnEnter", function(_)
		-- upvalues: Flag (ref), update (copy)
		Flag = true
		update()
	end)
	rawset(VRButton, "OnLeave", function(_)
		-- upvalues: T (copy), Flag (ref), Flag1 (ref), update (copy)
		if not next(T) then
			Flag = false
			Flag1 = false
			update()
		end
	end)
	rawset(VRButton, "OnDown", function(_)
		-- upvalues: Flag1 (ref), update (copy), onClicked (copy)
		Flag1 = true
		update()
		onClicked()
	end)
	rawset(VRButton, "OnUp", function(_)
		-- upvalues: Flag1 (ref), update (copy)
		Flag1 = false
		update()
	end)
	rawset(VRButton, "GetCurrentKeyValue", function(_)
		-- upvalues: p1 (copy), IsByteValueBelow (copy), Entry (copy)
		local Shift = p1:GetShift()
		local Caps = p1:GetCaps()
		
		if not IsByteValueBelow then
			return if Shift then Entry[1] else Entry[#Entry]
		elseif Caps and Shift then
			return string.lower(Entry[#Entry])
		elseif Caps or Shift then
			return Entry[1]
		else
			return string.lower(Entry[#Entry])
		end
	end)
	rawset(VRButton, "ContainsPoint", function(_, p2, p3): boolean
		-- upvalues: Parent1 (copy), Button (ref), PointInGuiObject (upval)
		local PointInGuiObjectResult: boolean = PointInGuiObject(Parent1, p2, p3)
		
		if not PointInGuiObjectResult then
			PointInGuiObjectResult = Button
			
			if PointInGuiObjectResult then
				local Frame = Button
				
				if PointInGuiObject(Frame, p2, p3) then
					return true
				end
				PointInGuiObjectResult = false
			end
		end
		return PointInGuiObjectResult
	end)
	rawset(VRButton, "Update", function(_)
		-- upvalues: update (copy)
		update()
	end)
	rawset(VRButton, "GetInstance", function(_)
		-- upvalues: Parent (copy)
		return Parent
	end)
	Parent.MouseButton1Down:connect(function()
		-- upvalues: VRButton (copy)
		VRButton:OnDown()
	end)
	Parent.MouseButton1Up:connect(function()
		-- upvalues: VRButton (copy)
		VRButton:OnUp()
	end)
	Parent.SelectionGained:connect(function()
		-- upvalues: T (copy), Parent (copy), VRButton (copy)
		T[Parent] = true
		VRButton:OnEnter()
	end)
	Parent.SelectionLost:connect(function()
		-- upvalues: T (copy), Parent (copy), VRButton (copy)
		T[Parent] = nil
		VRButton:OnLeave()
	end)
	
	if Button then
		Button.MouseButton1Down:connect(function()
			-- upvalues: VRButton (copy)
			VRButton:OnDown()
		end)
		Button.MouseButton1Up:connect(function()
			-- upvalues: VRButton (copy)
			VRButton:OnUp()
		end)
		Button.SelectionGained:connect(function()
			-- upvalues: T (copy), Button (ref), VRButton (copy)
			T[Button] = true
			VRButton:OnEnter()
		end)
		Button.SelectionLost:connect(function()
			-- upvalues: T (copy), Button (ref), VRButton (copy)
			T[Button] = nil
			VRButton:OnLeave()
		end)
	end
	update()
	
	return VRButton
end

local function CreateBaseVoiceState()
	return {
		Name = "Base",
		TransitionFrom = function(_) end,
		TransitionTo = function(_) end
	}
end

local function CreateListeningVoiceState()
	-- upvalues: CreateBaseVoiceState (copy), SoundService (copy)
	local Listening = CreateBaseVoiceState()
	Listening.Name = "Listening"
	
	function Listening:TransitionTo()
		-- upvalues: SoundService (upval)
		pcall(function()
			-- upvalues: SoundService (upval)
			SoundService:BeginRecording()
		end)
	end
	
	return Listening
end

local function CreateProcessingVoiceState()
	-- upvalues: CreateBaseVoiceState (copy), SoundService (copy)
	local Processing = CreateBaseVoiceState()
	Processing.Name = "Processing"
	local Enabled = false
	local v1 = nil
	
	function Processing:TransitionTo()
		-- upvalues: v1 (ref), SoundService (upval), Enabled (ref)
		coroutine.wrap(function()
			-- upvalues: v1 (upval), SoundService (upval), Enabled (upval)
			pcall(function()
				-- upvalues: v1 (upval), SoundService (upval)
				v1 = SoundService:EndRecording()
			end)
			Enabled = true
		end)()
	end
	
	function Processing:GetResultAsync()
		-- upvalues: Enabled (ref), v1 (ref)
		while not Enabled do
			wait()
		end
		return v1
	end
	
	return Processing
end

local function CreateWaitingVoiceState() --[[ Line: 679 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: CreateBaseVoiceState (copy)
	local Waiting = CreateBaseVoiceState()
	Waiting.Name = "Waiting"
	
	return Waiting
end

local Config = {
	Listening = { Processing = true },
	Processing = { Waiting = true },
	Waiting = { Listening = true }
}
local BindableEvent = Instance.new("BindableEvent")
local Data = {
	CurrentState = CreateWaitingVoiceState(),
	TransitionState = function(p1, CurrentState): boolean
		-- upvalues: Config (copy), BindableEvent (copy)
		if Config[p1.CurrentState.Name][CurrentState.Name] then
			p1.CurrentState:TransitionFrom()
			p1.CurrentState = CurrentState
			p1.CurrentState:TransitionTo()
			BindableEvent:Fire(p1.CurrentState)
			
			return true
		else
			return false
		end
	end,
	GetCurrentState = function(p1)
		return p1.CurrentState
	end,
	StateTransitionedEvent = BindableEvent.Event
}

local function ConstructKeyboardUI(List)
	-- upvalues: CorePackages (copy), CreateFunction (copy), _Color3_3 (copy), CreateVRButton (copy), _Color3 (copy), _Color3_4 (copy), RunService (copy), ExtendedInstance (copy), TextService (copy), Data (copy), CreateBaseVoiceState (copy), SoundService (copy), ContextActionService (copy), CreateKeyboardKey (copy), T (copy), tokenizeString (copy), ConvertFontSizeEnumToInt (copy), CreateWaitingVoiceState (copy)
	local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
	local Keyboard = Panel3D.Get("Keyboard")
	Keyboard:SetVisible(false)
	local Buttons = {}
	local Parent = CreateFunction("Frame")({
		Name = "VirtualKeyboard",
		BackgroundTransparency = 1,
		Active = true,
		Visible = false,
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0, 0, 0, 0)
	})
	local Frame = CreateFunction("TextButton")({
		Name = "TextEntryField",
		Text = "",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 4, 0, 4),
		Size = UDim2.new(1, -8, 1, -8),
		Font = Enum.Font.SourceSans,
		FontSize = Enum.FontSize.Size60,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = CreateFunction("Frame")({
			Name = "TextfieldBackground",
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Visible = true,
			Position = UDim2.new(0, 2, 0, 2),
			Size = UDim2.new(1, -4, 1, -4),
			BackgroundColor3 = Color3.new(0.8196078431372549, 0.8470588235294118, 0.8666666666666667),
			Parent = CreateFunction("ImageLabel")({
				Name = "TextEntryBackground",
				Image = "",
				BackgroundTransparency = 0.5,
				BorderSizePixel = 0,
				ClipsDescendants = true,
				Size = UDim2.new(0.5, 0, 0.125, 0),
				Position = UDim2.new(0.25, 0, 0, 0),
				BackgroundColor3 = Color3.new(0.12156862745098039, 0.12156862745098039, 0.12156862745098039),
				Parent = Parent
			})
		})
	})
	local v2 = CreateFunction("Frame")({
		Name = "TextfieldCursor",
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		Visible = true,
		ZIndex = 2,
		Size = UDim2.new(0, 5, 0.9, 0),
		Position = UDim2.new(0, 0, 0.05, 0),
		BackgroundColor3 = _Color3_3,
		Parent = Frame
	})
	local Parent1 = CreateFunction("ImageButton")({
		Name = "CloseButton",
		Image = "rbxasset://textures/ui/Keyboard/close_button_background.png",
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Size = UDim2.new(0.075, -10, 0.198, -10),
		Position = UDim2.new(0, -5, 0, -35),
		Parent = Parent
	})
	Parent1.SelectionImageObject = CreateFunction("ImageLabel")({
		Name = "Selection",
		Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png",
		BackgroundTransparency = 1,
		Size = UDim2.new(0.9, 0, 0.9, 0),
		Position = UDim2.new(0.05, 0, 0.05, 0)
	})
	CreateFunction("ImageLabel")({
		Name = "Icon",
		Image = "rbxasset://textures/ui/Keyboard/close_button_icon.png",
		BackgroundTransparency = 1,
		Size = UDim2.new(0.5, 0, 0.5, 0),
		Position = UDim2.new(0.25, 0, 0.25, 0),
		Parent = Parent1
	})
	local VRButton = CreateVRButton(Parent1)
	table.insert(Buttons, VRButton)
	local Parent2 = CreateFunction("Frame")({
		Name = "VoiceRecognitionContainer",
		BackgroundTransparency = 1,
		Active = true,
		Visible = false,
		Size = UDim2.new(1, 0, 0.85, 0),
		Position = UDim2.new(0, 0, 0.15, 0),
		Parent = Parent
	})
	local Copy = CreateFunction("Frame")({
		Name = "voiceRecognitionBackground1",
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		Active = true,
		Size = UDim2.new(1, 0, 0.75, 0),
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = _Color3,
		Parent = Parent2
	}):Clone()
	Copy.Size = UDim2.new(0.8, 0, 0.25, 0)
	Copy.Position = UDim2.new(0, 0, 0.75, 0)
	Copy.Parent = Parent2
	local VRButton1 = CreateVRButton(CreateFunction("TextButton")({
		Name = "DoneButton",
		Text = "Done",
		BackgroundTransparency = 0,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		Size = UDim2.new(0.2, -5, 0.25, -5),
		Position = UDim2.new(0.8, 5, 0.75, 5),
		BackgroundColor3 = _Color3_3,
		Font = Enum.Font.SourceSansBold,
		FontSize = Enum.FontSize.Size96,
		TextColor3 = _Color3_4,
		Parent = Parent2
	}))
	table.insert(Buttons, VRButton1)
	local v3 = CreateFunction("TextLabel")({
		Name = "VoiceProcessingStatus",
		Text = "",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(0.5, 0, 0.33, 0),
		Font = Enum.Font.SourceSansBold,
		FontSize = Enum.FontSize.Size96,
		TextColor3 = _Color3_4,
		Parent = Parent2
	})
	local function CreateVoiceVisualizerWidget()
		-- upvalues: CreateFunction (upval), _Color3_4 (upval), RunService (upval)
		local List = {}
		local Container = CreateFunction("Frame")({
			Name = "VoiceVisualizerContainer",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0)
		})
		local Data = { Container = Container }
		
		for i = 1, 50 do
			table.insert(List, (CreateFunction("Frame")({
				Name = "Bar",
				BackgroundTransparency = 0,
				Size = UDim2.new(0.02, -4, 1, 0),
				Position = UDim2.new(i / 50, 0, 0, 0),
				BackgroundColor3 = _Color3_4,
				Parent = Container
			})))
		end
		function Data:StartAnimation()
			-- upvalues: RunService (upval), List (copy)
			RunService:UnbindFromRenderStep("VoiceVisualizerWidget")
			RunService:BindToRenderStep("VoiceVisualizerWidget", Enum.RenderPriority.First.Value, function()
				-- upvalues: List (upval)
				for i, Value in pairs(List) do
					local ScaledMagnitude = ((math.abs((math.sin(tick() * 2.5 + i * 0.5026548245743669))) + math.abs((math.cos(tick() * 2.5 + i * 0.5026548245743669)))) / 2 - 0.3) * 1.4285714285714286
					Value.Size = UDim2.new(0.02, -4, ScaledMagnitude, 0)
					Value.Position = UDim2.new(i / 50, 0, (1 - ScaledMagnitude) / 2, 0)
				end
			end)
		end
		
		function Data:StopAnimation()
			-- upvalues: RunService (upval)
			RunService:UnbindFromRenderStep("VoiceVisualizerWidget")
		end
		
		return Data
	end
	
	local v4 = CreateVoiceVisualizerWidget()
	v4.Container.Parent = Parent2
	v4.Container.Size = UDim2.new(0.5, 0, 0.4, 0)
	v4.Container.Position = UDim2.new(0.25, 0, 0.4, 0)
	local ExtendedInstanceResult = ExtendedInstance(Parent)
	local v5 = nil
	local List1 = {}
	local v6 = false
	local v7 = false
	local CountText = 0
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local Flag = false
	
	local function SetTextFieldCursorPosition(EndIndex)
		-- upvalues: CountText (ref), Frame (copy), TextService (upval), v2 (copy), ConvertFontSizeEnumToInt (upval)
		CountText = Clamp(0, #Frame.Text, EndIndex)
		
		if not Frame.TextFits then
			CountText = #Frame.Text
		end
		local Segment = string.sub(Frame.Text, 1, CountText)
		v2.Position = UDim2.new(0, TextService:GetTextSize(Segment, ConvertFontSizeEnumToInt(Frame.FontSize), Frame.Font, Frame.AbsoluteSize).x, v2.Position.Y.Scale, v2.Position.Y.Offset)
	end
	
	local function UpdateTextEntryFieldText(BufferText) --[[ Line: 957 | Recovered 8 calls inlined by the compiler ]]
		-- upvalues: Frame (copy), SetTextFieldCursorPosition (copy), CountText (ref)
		Frame:SetTextFromInput(BufferText)
		SetTextFieldCursorPosition(CountText)
	end
	
	local BufferText = ""
	
	local function getBufferText() --[[ Line: 963 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v5 (ref), BufferText (ref)
		return if v5 and v5.TextBox then v5.TextBox.Text else BufferText
	end
	
	local function setBufferText(Value) --[[ Line: 969 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: v5 (ref), BufferText (ref), Frame (copy), SetTextFieldCursorPosition (copy), CountText (ref), UpdateTextEntryFieldText (copy)
		if v5 and v5.TextBox then
			v5.TextBox.Text = Value
			
			return
		end
		if BufferText ~= Value then
			BufferText = Value
			UpdateTextEntryFieldText(BufferText)
		end
	end
	
	local function calculateTextCursorPosition(X, Y): number
		-- upvalues: Frame (copy), TextService (upval), ConvertFontSizeEnumToInt (upval)
		local XDelta = X - Frame.AbsolutePosition.x
		local _ = Y - Frame.AbsolutePosition.y
		
		for i = 1, #Frame.Text do
			local Segment = string.sub(Frame.Text, 1, i)
			
			if XDelta < TextService:GetTextSize(Segment, ConvertFontSizeEnumToInt(Frame.FontSize), Frame.Font, Frame.AbsoluteSize).x then
				return i - 1
			end
		end
		return #Frame.Text
	end
	
	local v8 = nil
	rawset(ExtendedInstanceResult, "OpenedEvent", BindableEvent.Event)
	rawset(ExtendedInstanceResult, "ClosedEvent", BindableEvent1.Event)
	rawset(ExtendedInstanceResult, "GetCurrentKeyset", function(_)
		-- upvalues: List1 (copy), v8 (ref)
		return List1[v8]
	end)
	rawset(ExtendedInstanceResult, "SetCurrentKeyset", function(_, p1)
		-- upvalues: v8 (ref), List1 (copy)
		if p1 ~= v8 and List1[p1] ~= nil then
			if List1[v8] and List1[v8].container then
				List1[v8].container.Visible = false
			end
			v8 = p1
			
			if List1[v8] and List1[v8].container then
				List1[v8].container.Visible = true
			end
		end
	end)
	rawset(ExtendedInstanceResult, "SetVoiceMode", function(p1, _)
		-- upvalues: Parent2 (copy), Data (upval), CreateBaseVoiceState (upval), SoundService (upval)
		local Visible = false
		local CurrentKeyset = p1:GetCurrentKeyset()
		
		if CurrentKeyset and CurrentKeyset.container then
			CurrentKeyset.container.Visible = not Visible
		end
		Parent2.Visible = Visible
		
		if Visible then
			local Listening = CreateBaseVoiceState()
			Listening.Name = "Listening"
			
			function Listening:TransitionTo()
				-- upvalues: SoundService (upval)
				pcall(function()
					-- upvalues: SoundService (upval)
					SoundService:BeginRecording()
				end)
			end
			
			Data:TransitionState(Listening)
		end
	end)
	rawset(ExtendedInstanceResult, "GetCaps", function(_)
		-- upvalues: v6 (ref)
		return v6
	end)
	rawset(ExtendedInstanceResult, "SetCaps", function(p1, p2)
		-- upvalues: v6 (ref)
		v6 = p2
		
		for _, Key in pairs(p1:GetCurrentKeyset().keys) do
			Key:Update()
		end
	end)
	rawset(ExtendedInstanceResult, "GetShift", function(_)
		-- upvalues: v7 (ref)
		return v7
	end)
	rawset(ExtendedInstanceResult, "SetShift", function(p3, p4)
		-- upvalues: v7 (ref)
		v7 = p4
		
		for _, Key in pairs(p3:GetCurrentKeyset().keys) do
			Key:Update()
		end
	end)
	local Flag1 = false
	local ChangedConnection = nil
	local FocusLostConnection = nil
	local EventConnection = nil
	
	local function disconnectKeyboardEvents() --[[ Line: 1063 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ChangedConnection (ref), FocusLostConnection (ref), EventConnection (ref)
		if ChangedConnection then
			ChangedConnection:disconnect()
		end
		ChangedConnection = nil
		
		if FocusLostConnection then
			FocusLostConnection:disconnect()
		end
		FocusLostConnection = nil
		
		if EventConnection then
			EventConnection:disconnect()
		end
		EventConnection = nil
	end
	
	rawset(ExtendedInstanceResult, "Open", function(p5, p6)
		-- upvalues: Flag (ref), v5 (ref), Parent (copy), Keyboard (copy), ChangedConnection (ref), FocusLostConnection (ref), EventConnection (ref), Frame (copy), SetTextFieldCursorPosition (copy), CountText (ref), Flag1 (ref), BufferText (ref), Panel3D (copy), ContextActionService (upval), v8 (ref), List1 (copy), BindableEvent (copy), disconnectKeyboardEvents (copy), UpdateTextEntryFieldText (copy), setBufferText (copy)
		if Flag then return end
		Flag = true
		v5 = p6
		p5:SetCurrentKeyset(1)
		p5:SetVoiceMode(false)
		Parent.Visible = true
		Keyboard:ResizeStuds(5.9, 2.25, 320)
		local _CFrame = CFrame.new()
		disconnectKeyboardEvents()
		if p6.TextBox then
			ChangedConnection = p6.TextBox.Changed:connect(function(p7)
				-- upvalues: p6 (copy), Frame (upval), SetTextFieldCursorPosition (upval), CountText (upval), UpdateTextEntryFieldText (upval)
				if p7 == "Text" then
					UpdateTextEntryFieldText(p6.TextBox.Text)
				end
			end)
			FocusLostConnection = p6.TextBox.FocusLost:connect(function(EnterPressed)
				-- upvalues: Flag1 (upval), p5 (copy)
				if not Flag1 then
					p5:Close(EnterPressed)
				end
			end)
			
			if p6.TextBox.ClearTextOnFocus then
				setBufferText("")
			else
				UpdateTextEntryFieldText(p6.TextBox.Text)
			end
			local ContainerOf = Panel3D.FindContainerOf(p6.TextBox)
			
			if ContainerOf then
				EventConnection = Panel3D.OnPanelClosed.Event:connect(function(Name)
					-- upvalues: ContainerOf (copy), p5 (copy)
					if Name == ContainerOf.name then
						p5:Close(false)
					end
				end)
				local NewAbsolutePosition = p6.TextBox.AbsolutePosition + Vector2.new(0.5, 1) * p6.TextBox.AbsoluteSize
				_CFrame = ContainerOf:GetCFrameInCameraSpace() * CFrame.new(ContainerOf:GetGuiPositionInPanelSpace(NewAbsolutePosition)) * CFrame.new(0, -Keyboard.height * 0.65, 0.5) * CFrame.Angles(-0.39269908169872414, 0, 0)
			else
				_CFrame = Panel3D.GetHeadLookXZ(true) * CFrame.Angles(0.39269908169872414, 0, 0) * CFrame.new(0, -1, -5)
			end
		else
			setBufferText("")
		end
		ContextActionService:BindCoreAction("VirtualKeyboardControllerInput", function(_, UserInputState, Input)
			-- upvalues: SetTextFieldCursorPosition (upval), CountText (upval), p5 (copy), v8 (upval), List1 (upval)
			if UserInputState == Enum.UserInputState.End then
				if Input.KeyCode == Enum.KeyCode.ButtonL1 then
					SetTextFieldCursorPosition(CountText - 1)
					
					return
				end
				if Input.KeyCode == Enum.KeyCode.ButtonR1 then
					SetTextFieldCursorPosition(CountText + 1)
					
					return
				end
				if Input.KeyCode == Enum.KeyCode.ButtonX then
					p5:BackspaceAtCursor()
					
					return
				end
				if Input.KeyCode == Enum.KeyCode.ButtonY then
					p5:SubmitCharacter(" ", false)
					
					return
				end
				if Input.KeyCode == Enum.KeyCode.ButtonL2 then
					if v8 then
						p5:SetCurrentKeyset(v8 % #List1 + 1)
					end
				elseif Input.KeyCode == Enum.KeyCode.ButtonL3 then
					p5:SetCaps(not p5:GetCaps())
				else
					if Input.KeyCode == Enum.KeyCode.ButtonB then
						p5:Close(false)
					end
				end
			end
		end, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1, Enum.KeyCode.ButtonL2, Enum.KeyCode.ButtonL3, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonY, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonB)
		p5.Parent = Keyboard:GetGUI()
		Keyboard:SetType(Panel3D.Type.Fixed, { CFrame = _CFrame })
		Keyboard:SetCanFade(false)
		Keyboard:SetVisible(true, true)
		Keyboard:ForceShowUntilLookedAt()
		
		function Keyboard:OnUpdate() end
		
		BindableEvent:Fire()
	end)
	rawset(ExtendedInstanceResult, "Close", function(p5, Enabled)
		-- upvalues: Flag (ref), ChangedConnection (ref), FocusLostConnection (ref), EventConnection (ref), ContextActionService (upval), Keyboard (copy), Parent (copy), Panel3D (copy), BindableEvent1 (copy), disconnectKeyboardEvents (copy)
		local IsEnabled = Enabled == true
		
		if not Flag then return end
		Flag = false
		disconnectKeyboardEvents()
		ContextActionService:UnbindCoreAction("VirtualKeyboardControllerInput")
		Keyboard:OnMouseLeave()
		Keyboard:SetVisible(false, true)
		Parent.Visible = false
		Panel3D.Get("Topbar3D"):SetVisible(true)
		p5:SubmitText(IsEnabled, false)
		BindableEvent1:Fire()
	end)
	rawset(ExtendedInstanceResult, "SubmitText", function(_, Submitted, p5)
		-- upvalues: v5 (ref), BufferText (ref), Panel3D (copy), Keyboard (copy), Flag1 (ref), getBufferText (copy)
		local TextBox = v5 and v5.TextBox
		
		if TextBox then
			if Submitted then
				TextBox.Text = getBufferText()
			end
			local ContainerOf = Panel3D.FindContainerOf(TextBox)
			local IsLinkedToMatch: boolean = p5 and (ContainerOf and ContainerOf.linkedTo == Keyboard)
			
			if IsLinkedToMatch then
				Flag1 = true
			end
			TextBox:ReleaseFocus(Submitted)
			
			if IsLinkedToMatch then
				TextBox:CaptureFocus()
				Flag1 = false
			end
		end
	end)
	rawset(ExtendedInstanceResult, "GetCurrentOptions", function(_)
		-- upvalues: v5 (ref)
		return v5
	end)
	rawset(ExtendedInstanceResult, "BackspaceAtCursor", function(_)
		-- upvalues: CountText (ref), v5 (ref), BufferText (ref), Frame (copy), SetTextFieldCursorPosition (copy), UpdateTextEntryFieldText (copy), getBufferText (copy), setBufferText (copy)
		if CountText >= 1 then
			local BufferText1 = getBufferText()
			local Text = string.sub(BufferText1, 1, CountText - 1) .. string.sub(BufferText1, CountText + 1, #BufferText1)
			local CountTextDelta = CountText - 1
			setBufferText(Text)
			SetTextFieldCursorPosition(CountTextDelta)
		end
	end)
	rawset(ExtendedInstanceResult, "SubmitCharacter", function(p5, Text, p6)
		-- upvalues: v5 (ref), BufferText (ref), CountText (ref), Frame (copy), SetTextFieldCursorPosition (copy), UpdateTextEntryFieldText (copy), getBufferText (copy), setBufferText (copy)
		local BufferText1 = getBufferText()
		local Text1 = string.sub(BufferText1, 1, CountText) .. Text .. string.sub(BufferText1, CountText + 1, #BufferText1)
		setBufferText(Text1)
		SetTextFieldCursorPosition(CountText + #Text)
		
		if p6 and p5:GetShift() then
			p5:SetShift(false)
		end
	end)
	
	for _, Value1 in pairs(List) do
		local Keys = {}
		local Container = CreateFunction("Frame")({
			Name = "KeyboardSizeConstrainer",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, -20),
			Position = UDim2.new(0, 0, 0, 20),
			Parent = Parent
		})
		local Largest = 0
		local Largest1 = 0
		local NewY = 0
		
		for _, Value in pairs(Value1) do
			local NewX = 0
			local W = 1
			local H = 1
			local W2 = nil
			local H2 = nil
			local X2 = nil
			local Y2 = nil
			
			for _, Vector in pairs(Value) do
				if type(Vector) ~= "table" then
					if type(Vector) == "string" then
						if Vector == "" then
							Vector = " "
						end
						local Data1 = {
							x = NewX,
							y = NewY,
							width = W,
							height = H,
							x2 = X2,
							y2 = Y2,
							width2 = W2,
							height2 = H2
						}
						table.insert(Keys, (CreateKeyboardKey(ExtendedInstanceResult, Data1, tokenizeString(Vector, "\n"))))
						NewX += W
						Largest = math.max(Largest, NewX)
						Largest1 = math.max(Largest1, NewY + H)
						W = 1
						H = 1
						W2 = nil
						H2 = nil
						X2 = nil
						Y2 = nil
					end
					continue
				end
				if Vector.w then
					W = Vector.w
				end
				if Vector.h then
					H = Vector.h
				end
				if Vector.x then
					NewX += Vector.x
				end
				if Vector.y then
					NewY += Vector.y
				end
				if Vector.x2 then
					X2 = Vector.x2
				end
				if Vector.y2 then
					Y2 = Vector.y2
				end
				if Vector.w2 then
					W2 = Vector.w2
				end
				if Vector.h2 then
					H2 = Vector.h2
				end
			end
			NewY += 1
		end
		for _, Key in pairs(Keys) do
			Key.Position = UDim2.new(Key.Position.X.Scale / Largest, 0, Key.Position.Y.Scale / Largest1, 0)
			Key.Size = UDim2.new(Key.Size.X.Scale / Largest, 0, Key.Size.Y.Scale / Largest1, 0)
			Key.Parent = Container
		end
		Container.SizeConstraint = Enum.SizeConstraint.RelativeXX
		Container.Size = UDim2.new(1, 0, -Largest1 / Largest, 0)
		Container.Position = UDim2.new(0, 0, 1, 0)
		Container.Visible = false
		table.insert(List1, { keys = Keys, container = Container })
	end
	ExtendedInstanceResult:SetCurrentKeyset(1)
	Frame.MouseButton1Click:connect(function()
		-- upvalues: SetTextFieldCursorPosition (copy), calculateTextCursorPosition (copy), Keyboard (copy)
		SetTextFieldCursorPosition((calculateTextCursorPosition(Keyboard.lookAtPixel.X, Keyboard.lookAtPixel.Y)))
	end)
	VRButton.MouseButton1Click:connect(function()
		-- upvalues: ExtendedInstanceResult (copy)
		ExtendedInstanceResult:Close(false)
	end)
	VRButton1.MouseButton1Click:connect(function()
		-- upvalues: Data (upval), CreateBaseVoiceState (upval), SoundService (upval)
		if Data:GetCurrentState().Name == "Listening" then
			local Processing = CreateBaseVoiceState()
			Processing.Name = "Processing"
			local Enabled = false
			local v9 = nil
			
			function Processing:TransitionTo()
				-- upvalues: v9 (ref), SoundService (upval), Enabled (ref)
				coroutine.wrap(function()
					-- upvalues: v9 (upval), SoundService (upval), Enabled (upval)
					pcall(function()
						-- upvalues: v9 (upval), SoundService (upval)
						v9 = SoundService:EndRecording()
					end)
					Enabled = true
				end)()
			end
			
			function Processing:GetResultAsync()
				-- upvalues: Enabled (ref), v9 (ref)
				while not Enabled do
					wait()
				end
				return v9
			end
			
			Data:TransitionState(Processing)
		end
	end)
	
	local function onVoiceProcessingStateChanged(CurrentState)
		-- upvalues: v3 (copy), v4 (copy), T (upval), v5 (ref), BufferText (ref), Frame (copy), SetTextFieldCursorPosition (copy), CountText (ref), Data (upval), CreateBaseVoiceState (upval), ExtendedInstanceResult (copy), UpdateTextEntryFieldText (copy), setBufferText (copy), CreateWaitingVoiceState (upval)
		if CurrentState.Name == "Listening" then
			v3.Text = "Listening..."
		elseif CurrentState.Name == "Processing" then
			v3.Text = "Processing..."
		elseif CurrentState.Name == "Waiting" then
			v3.Text = "Done"
		end
		if CurrentState.Name == "Processing" then
			coroutine.wrap(function()
				-- upvalues: v4 (upval), CurrentState (copy), T (upval), v5 (upval), BufferText (upval), Frame (upval), SetTextFieldCursorPosition (upval), CountText (upval), v3 (upval), Data (upval), CreateBaseVoiceState (upval), UpdateTextEntryFieldText (upval), setBufferText (upval), CreateWaitingVoiceState (upval)
				v4:StopAnimation()
				local ResultAsync = CurrentState:GetResultAsync()
				
				if ResultAsync and ResultAsync.Status == T.ASR_STATUS_OK then
					local Response = ResultAsync.Response
					setBufferText(Response)
				else
					v3.Text = "An error occurred, please try again."
					wait(2)
				end
				Data:TransitionState(CreateWaitingVoiceState())
			end)()
			
			return
		end
		if CurrentState.Name == "Listening" then
			v4:StartAnimation()
			
			return
		end
		if CurrentState.Name == "Waiting" then
			ExtendedInstanceResult:SetVoiceMode(false)
		end
	end
	
	Data.StateTransitionedEvent:connect(onVoiceProcessingStateChanged)
	onVoiceProcessingStateChanged(Data:GetCurrentState())
	
	return ExtendedInstanceResult
end

local v9 = nil

local function GetKeyboard() --[[ Line: 1352 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: v9 (ref), ConstructKeyboardUI (copy), SymW8W24Speaker (copy), W22AbcW8W24Speaker (copy)
	if v9 == nil then
		v9 = ConstructKeyboardUI({ SymW8W24Speaker, W22AbcW8W24Speaker })
	end
	return v9
end

local Module = {
	CreateVirtualKeyboardOptions = function(_, TextBox)
		return { TextBox = TextBox }
	end,
	ShowVirtualKeyboard = function(_, _) end,
	CloseVirtualKeyboard = function(_) end
}
Module.OpenedEvent = GetKeyboard().OpenedEvent
Module.ClosedEvent = GetKeyboard().ClosedEvent

return Module