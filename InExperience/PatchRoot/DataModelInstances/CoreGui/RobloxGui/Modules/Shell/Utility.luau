-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.4ms ]]

local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local Players = game:GetService("Players")
local _ = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local PlatformService = nil
pcall(function()
	-- upvalues: PlatformService (ref)
	PlatformService = game:GetService("PlatformService")
end)
local Module = {
	IsFinite = function(X): boolean
		return X == X and (X ~= math.huge and X ~= -math.huge)
	end
}

function Module.FindAncestorOfType(Parent, ClassName)
	-- upvalues: Module (copy)
	local Parent1 = Parent and Parent.Parent
	
	if not Parent1 then
		return nil
	elseif Parent1:IsA(ClassName) then
		return Parent1
	else
		return Module.FindAncestorOfType(Parent1, ClassName)
	end
end

function Module.CalculateRelativeDimensions(p1, p2, Vector, _): UDim2
	-- upvalues: GuiService (copy), Module (copy)
	local ScreenResolution = GuiService:GetScreenResolution()
	local SurfaceGui = Module.FindAncestorOfType(p1, "SurfaceGui")
	
	if SurfaceGui then
		ScreenResolution = SurfaceGui.CanvasSize
	end
	local ScaledX = p2 / Vector
	
	if Vector.y > 0 and ScreenResolution.y > 0 then
		ScaledX *= Vector.x / Vector.y / (ScreenResolution.x / ScreenResolution.y)
		local Parent = p1.Parent
		
		if Parent then
			local Vector1 = 1 / (Parent.AbsoluteSize / ScreenResolution)
			
			if Module.IsFinite(Vector1.x) and Module.IsFinite(Vector1.y) then
				return UDim2.new(Vector1.x * ScaledX.x, 0, Vector1.y * ScaledX.y, 0)
			end
		end
	end
	return UDim2.new(ScaledX.x, 0, ScaledX.y, 0)
end

Module.Enum = {
	Anchor = {
		TopLeft = 1,
		TopMiddle = 2,
		TopRight = 3,
		CenterLeft = 4,
		Center = 5,
		CenterRight = 6,
		BottomLeft = 7,
		BottomMiddle = 8,
		BottomRight = 9
	}
}

function Module.CalculateFit(Frame, p1): UDim2
	local AbsoluteSizeRatio = Frame.AbsoluteSize / p1
	local ScaledSmallest = p1 * math.min(AbsoluteSizeRatio.X, AbsoluteSizeRatio.Y)
	
	return UDim2.new(0, ScaledSmallest.X, 0, ScaledSmallest.Y)
end

function Module.CalculateFill(Frame, p1): UDim2
	local AbsoluteSizeRatio = Frame.AbsoluteSize / p1
	local ScaledLargest = p1 * math.max(AbsoluteSizeRatio.X, AbsoluteSizeRatio.Y)
	
	return UDim2.new(0, ScaledLargest.X, 0, ScaledLargest.Y)
end

local T = {}

local function getActiveTween(p1, p2) --[[ Line: 95 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	return T[p1] and T[p1][p2]
end

local function setActiveTween(Key, p1, p2) --[[ Line: 99 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	if not T[Key] then
		T[Key] = {}
	end
	T[Key][p1] = p2
end

function Module.Linear(p1, p2, p3, p4)
	return if p4 <= p1 then p2 + p3 else p3 * p1 / p4 + p2
end

function Module.EaseOutQuad(p1, p2, p3, p4)
	if p4 <= p1 then
		return p2 + p3
	else
		local A = p1 / p4
		
		return -p3 * A * (A - 2) + p2
	end
end

function Module.EaseInOutQuad(p1, p2: number, p3: number, p4: number): number
	if p4 <= p1 then
		return p2 + p3
	end
	local A = p1 / (p4 / 2)
	
	if A < 1 then
		return p3 / 2 * A * A + p2
	else
		local B = A - 1
		
		return -p3 / 2 * (B * (B - 2) - 1) + p2
	end
end

function Module.SCurveUDim2(p1, p2, Vector, p3)
	if p3 <= p1 then
		return p2 + Vector
	end
	local A = p1 / p3
	
	if A < 0 then
		A = 0
	end
	if A > 1 then
		A = 1
	end
	local B = 3 * A * A - 2 * A * A * A
	
	return UDim2.new(B * Vector.X.Scale, B * Vector.X.Offset, B * Vector.Y.Scale, B * Vector.Y.Offset) + p2
end

function Module.SCurveVector2(p1, p2, Vector, p3)
	if p3 <= p1 then
		return p2 + Vector
	end
	local A = p1 / p3
	
	if A < 0 then
		A = 0
	end
	if A > 1 then
		A = 1
	end
	local B = 3 * A * A - 2 * A * A * A
	
	return Vector2.new(B * Vector.X, B * Vector.Y) + p2
end

function Module.PropertyTweener(p1, p2, p3, p4, p5, p6, p7, Callback1)
	-- upvalues: Module (copy), T (copy), RunService (copy), setActiveTween (copy), getActiveTween (copy)
	local Callback = p6 or Module.Linear
	local p8 = p7 or false
	local Data = { StartTime = tick() }
	Data.EndTime = Data.StartTime + p5
	Data.Cancelled = false
	local Flag = false
	local ClampResult = 0
	
	local function setValue(p9) --[[ Line: 165 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: p1 (copy), p2 (copy)
		if p1 then
			p1[p2] = p9
		end
	end
	
	local function finalize()
		-- upvalues: Callback (ref), p3 (copy), p4 (copy), p1 (copy), p2 (copy), Flag (ref), ClampResult (ref), T (upval), Data (copy), Callback1 (copy), setValue (copy), setActiveTween (upval), getActiveTween (upval)
		local CallbackResult = Callback(1, p3, p4 - p3, 1)
		setValue(CallbackResult)
		Flag = true
		ClampResult = 1
		
		if getActiveTween(p2, p1) == Data then
			setActiveTween(p2, p1, nil)
		end
		if Callback1 then
			Callback1()
		end
	end
	
	if p8 or (not T[p2] or not T[p2][p1]) then
		if getActiveTween(p2, p1) then
			getActiveTween(p2, p1):Cancel()
		end
		setActiveTween(p2, p1, Data)
		local CallbackResult = Callback(0, p3, p4 - p3, p5)
		setValue(CallbackResult)
		spawn(function()
			-- upvalues: Data (copy), p1 (copy), Callback (ref), p3 (copy), p4 (copy), p5 (copy), p2 (copy), ClampResult (ref), Module (upval), RunService (upval), finalize (copy), T (upval), setValue (copy), setActiveTween (upval), getActiveTween (upval)
			local CurrentTime = tick()
			while CurrentTime < Data.EndTime and (p1 and not Data.Cancelled) do
				local CallbackResult = Callback(CurrentTime - Data.StartTime, p3, p4 - p3, p5)
				setValue(CallbackResult)
				ClampResult = Module.Clamp(0, 1, (CurrentTime - Data.StartTime) / p5)
				RunService.RenderStepped:wait()
				CurrentTime = tick()
			end
			if Data.Cancelled == false and p1 then
				finalize()
			end
			if getActiveTween(p2, p1) == Data then
				setActiveTween(p2, p1, nil)
			end
		end)
	else
		Flag = true
	end
	function Data:GetFinal()
		-- upvalues: p4 (copy)
		return p4
	end
	
	function Data:GetPercentComplete()
		-- upvalues: ClampResult (ref)
		return ClampResult
	end
	
	function Data:IsFinished()
		-- upvalues: Flag (ref)
		return Flag
	end
	
	function Data.Finish(p9)
		-- upvalues: Flag (ref), finalize (copy)
		if not Flag then
			p9:Cancel()
			finalize()
		end
	end
	
	function Data:Cancel()
		-- upvalues: Data (copy), Flag (ref), p2 (copy), p1 (copy), T (upval), setActiveTween (upval), getActiveTween (upval)
		Data.Cancelled = true
		Flag = true
		
		if getActiveTween(p2, p1) == Data then
			setActiveTween(p2, p1, nil)
		end
	end
	
	return Data
end

function Module.CancelTweens(List)
	for i, Value in pairs(List) do
		Value:Finish()
		List[i] = nil
	end
end

function Module.Signal()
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
			return BindableEvent.Event:connect(function()
				-- upvalues: Callback (copy), List (upval), Selected (upval)
				Callback(unpack(List, 1, Selected))
			end)
		end,
		wait = function(_)
			-- upvalues: BindableEvent (copy), List (ref), Selected (ref)
			BindableEvent.Event:wait()
			assert(List, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")
			
			return unpack(List, 1, Selected)
		end
	}
end

function Module.DisconnectEvent(p9)
	if p9 then
		p9:disconnect()
	end
	return nil
end

function Module.DisconnectEvents(List)
	if List and type(List) == "table" then
		for _, Value in pairs(List) do
			Value:disconnect()
		end
	end
end

function Module.Clamp(X: number, X1: number, X2: number): number
	return (math.max(X, (math.min(X1, X2))))
end

function Module.ClampVector2(Vector, Vector1, Vector3): Vector2
	-- upvalues: Module (copy)
	return Vector2.new(Module.Clamp(Vector.x, Vector1.x, Vector3.x), Module.Clamp(Vector.y, Vector1.y, Vector3.y))
end

function Module.TweenPositionOrSet(Object, ...)
	if Object:IsDescendantOf(game) then
		Object:TweenPositionInternal(...)
	else
		Object.Position = select(1, ...)
	end
end

function Module.ClampCanvasPosition(ScrollFrame, Vector): Vector2
	-- upvalues: Module (copy)
	local AbsoluteSize = ScrollFrame.Parent and ScrollFrame.Parent.AbsoluteSize or Vector2.new(0, 0)
	local _Vector2 = Vector2.new(ScrollFrame.CanvasSize.X.Scale * AbsoluteSize.X + ScrollFrame.CanvasSize.X.Offset, ScrollFrame.CanvasSize.Y.Scale * AbsoluteSize.Y + ScrollFrame.CanvasSize.Y.Offset)
	
	return Vector2.new(Module.Clamp(0, _Vector2.X - ScrollFrame.AbsoluteWindowSize.X, Vector.X), (Module.Clamp(0, _Vector2.Y - ScrollFrame.AbsoluteWindowSize.Y, Vector.Y)))
end

function Module.Round(p9, p10)
	local p11 = p10 or 1
	
	return math.floor((p9 + p11 / 2) / p11) * p11
end

function Module.ChompString(p9)
	return tostring(p9):gsub("^%s+", ""):gsub("%s+$", "")
end

function Module.SpaceNormalizeString(p9)
	return tostring(p9):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
end

local function getDelimiterByLocale()
	-- upvalues: LocalizationService (copy)
	local Lowered = LocalizationService.RobloxLocaleId:lower()
	local Map = {
		["en-us"] = ",",
		["zh-hk"] = "",
		["zh-tw"] = "",
		["nb-no"] = " ",
		["es-es"] = " ",
		["nl-nl"] = ".",
		["it-it"] = ".",
		["tr-tr"] = ".",
		["ru-ru"] = " ",
		["fi-fi"] = " ",
		["da-dk"] = ".",
		["de-de"] = ".",
		["fr-fr"] = " ",
		["pt-br"] = ".",
		["pt-pt"] = ".",
		["pl-pl"] = " ",
		["sv-se"] = " "
	}
	
	return if Map[Lowered] then Map[Lowered] else ","
end

function Module.FormatNumberString(p9): string
	-- upvalues: getDelimiterByLocale (copy), Module (copy)
	local DelimiterByLocale = getDelimiterByLocale()
	local ChompStringResult: string = Module.ChompString(p9)
	local Formatted = string.format("%%1%s%%2", DelimiterByLocale)
	repeat
		local Replaced2
		ChompStringResult, Replaced2 = string.gsub(ChompStringResult, "^(-?%d+)(%d%d%d)", Formatted)
	until Replaced2 == 0
	return ChompStringResult
end

function Module.PrettyPrint(List): string
	-- upvalues: Module (copy)
	if type(List) ~= "table" then
		return if type(List) == "string" then "'" .. List .. "'" else tostring(List)
	end
	local Str = "{"
	
	for i, Value in pairs(List) do
		local Text: string = Str == "{" and Str or Str .. ", "
		
		if type(i) == "string" then
			Text ..= i .. " = "
		elseif type(i) ~= "number" then
			Text ..= "[" .. i .. "] = "
		end
		Str = Text .. Module.PrettyPrint(Value)
	end
	return Str .. "}"
end

local function SCurveTranform(p9, p10, p11)
	-- upvalues: Module (copy)
	local p12 = p10 or 0.35
	local p13 = p11 or 0.8
	local ClampResult: number = Module.Clamp(-1, 1, p9)
	
	return if ClampResult >= 0 then p12 * ClampResult / (p12 - ClampResult + 1) else -(p13 * -ClampResult / (p13 + ClampResult + 1))
end

local function toSCurveSpace(Value: number, p9): number --[[ Line: 425 | Recovered 2 calls inlined by the compiler ]]
	local p10 = p9 or 0.1
	
	return (1 + p10) * (math.abs(Value) * 2 - 1) - p10
end

local function fromSCurveSpace(A: number): number --[[ Line: 430 | Recovered 2 calls inlined by the compiler ]]
	return A / 2 + 0.5
end

function Module.GamepadLinearToCurve(Vector, p9, _, _): Vector2
	-- upvalues: Module (copy), toSCurveSpace (copy), fromSCurveSpace (copy)
	local X: number = Vector.x
	local SCurveSpace: number = toSCurveSpace(math.abs(X), p9)
	local A = 0.35
	local B = 0.8
	local ClampResult: number = Module.Clamp(-1, 1, SCurveSpace)
	
	local function onAxis(Value: number)
		-- upvalues: p9 (copy), Module (upval), toSCurveSpace (upval), fromSCurveSpace (upval)
		local SCurveSpace: number = toSCurveSpace(math.abs(Value), p9)
		local A = 0.35
		local B = 0.8
		local ClampResult: number = Module.Clamp(-1, 1, SCurveSpace)
		
		return Module.Clamp(-1, 1, fromSCurveSpace(if ClampResult >= 0 then A * ClampResult / (A - ClampResult + 1) else -(B * -ClampResult / (B + ClampResult + 1))) * (if Value < 0 then -1 else 1))
	end
	
	return Vector2.new(Module.Clamp(-1, 1, fromSCurveSpace(if ClampResult >= 0 then A * ClampResult / (A - ClampResult + 1) else -(B * -ClampResult / (B + ClampResult + 1))) * (if X < 0 then -1 else 1)), onAxis(Vector.y))
end

function Module.IsFastFlagEnabled(p9)
	local Success, Result = pcall(function()
		-- upvalues: p9 (copy)
		return settings():GetFFlag(p9)
	end)
	
	return Success and Result
end

function Module.GetFastVariable(p9)
	local Success, Result = pcall(function()
		-- upvalues: p9 (copy)
		return settings():GetFVariable(p9)
	end)
	
	return Success and Result
end

local function getLocalPlayer()
	-- upvalues: Players (copy)
	while Players.LocalPlayer == nil do
		wait()
	end
	return Players.LocalPlayer
end

function Module.IsFeatureNonZero(p9): boolean
	-- upvalues: Module (copy)
	return (tonumber(Module.GetFastVariable(p9)) or 0) ~= 0
end

function Module.IsFeatureRolledOut(p9): boolean
	-- upvalues: Players (copy), Module (copy)
	while Players.LocalPlayer == nil do
		wait()
	end
	return Players.LocalPlayer.UserId % 100 < (tonumber(Module.GetFastVariable(p9)) or 0)
end

function Module.ExponentialRepeat(p10, Callback, p11)
	local Count = 1
	local p12 = p11 or 6
	while Count <= p12 and p10() do
		if Callback() then break end
		wait(Count ^ 2)
		Count += 1
	end
end

function Module.SplitString(Text: string, Text1)
	local List = {}
	
	if Text and Text1 then
		for i in string.gmatch(Text, "([^" .. Text1 .. "]+)") do
			table.insert(List, i)
		end
	end
	return List
end

local function findAssetsHelper(Object, List, Text)
	-- upvalues: findAssetsHelper (copy)
	if not Object then return end
	if Object:IsA("CharacterMesh") then
		if Object.MeshId > 0 then
			table.insert(List, Text .. tostring(Object.MeshId))
		end
		if Object.BaseTextureId > 0 then
			table.insert(List, Text .. tostring(Object.BaseTextureId))
		end
		if Object.OverlayTextureId > 0 then
			table.insert(List, Text .. tostring(Object.OverlayTextureId))
		end
	elseif Object:IsA("FileMesh") then
		table.insert(List, Object.MeshId)
		table.insert(List, Object.TextureId)
	elseif Object:IsA("Decal") then
		table.insert(List, Object.Texture)
	elseif Object:IsA("Pants") then
		table.insert(List, Object.PantsTemplate)
	elseif Object:IsA("Shirt") then
		table.insert(List, Object.ShirtTemplate)
	end
	for _, Child in pairs(Object:GetChildren()) do
		findAssetsHelper(Child, List, Text)
	end
end

function Module.FindAssetsInModel(p13, p14)
	-- upvalues: findAssetsHelper (copy)
	local T = {}
	findAssetsHelper(p13, T, p14 or "https://assetgame.roblox.com/asset/?id=")
	
	return T
end

function Module.ConvertFontSizeEnumToInt(p13): string
	return string.match(p13.Name, "%d+") or 10
end

function Module.Upper(Text: string)
	-- upvalues: PlatformService (ref)
	if PlatformService then
		return PlatformService:Upper(Text)
	else
		return string.upper(Text)
	end
end

function Module.SetSelectedCoreObject(SelectedCoreObject)
	-- upvalues: GuiService (copy)
	GuiService.SelectedCoreObject = SelectedCoreObject
end

function Module.AddSelectionParent(SelectionName, SelectionName1)
	-- upvalues: GuiService (copy)
	GuiService:AddSelectionParent(SelectionName, SelectionName1)
end

function Module.RemoveSelectionGroup(SelectionName)
	-- upvalues: GuiService (copy)
	GuiService:RemoveSelectionGroup(SelectionName)
end

function Module.GetTextBounds(Label)
	-- upvalues: TextService (copy)
	local Flag = false
	local TextBounds = nil
	
	if Label then
		if Label.TextFits then
			TextBounds = Label.TextBounds
			Flag = true
			
			return Flag, TextBounds
		end
		if not Label.TextWrapped then
			TextBounds = TextService:GetTextSize(Label.Text, Label.TextSize, Label.Font, Vector2.new(0, 0))
			Flag = true
		end
	end
	return Flag, TextBounds
end

function Module.ResizeButtonWithText(p13, Label, p14: number, p15: number): boolean
	-- upvalues: Module (copy)
	local Flag = false
	local TextBounds, TextBounds2 = Module.GetTextBounds(Label)
	
	if TextBounds and p13.Size.X.Scale == 0 and p13.Size.Y.Scale == 0 then
		local _Vector2 = Vector2.new(p13.Size.X.Offset, p13.Size.Y.Offset)
		local X = _Vector2.X
		local Y = _Vector2.Y
		
		if p14 and _Vector2.X < TextBounds2.X + p14 * 2 then
			X = TextBounds2.X + p14 * 2
			Flag = true
		end
		if p15 and _Vector2.Y < TextBounds2.Y + p15 * 2 then
			Y = TextBounds2.Y + p15 * 2
			Flag = true
		end
		if Flag then
			p13.Size = UDim2.new(0, X, 0, Y)
		end
	end
	return Flag
end

function Module.ResizeButtonWithDynamicText(p13, p14, p15, p16, p17)
	-- upvalues: Module (copy)
	local ResizeButtonWithTextResult = Module.ResizeButtonWithText(p13, p14, p16, p17) or false
	local Text = p14.Text
	
	if p15 and #p15 > 0 then
		for i = 1, #p15 do
			p14.Text = p15[i]
			ResizeButtonWithTextResult = Module.ResizeButtonWithText(p13, p14, p16, p17) or ResizeButtonWithTextResult
		end
	end
	p14.Text = Text
	
	return ResizeButtonWithTextResult
end

return Module