-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
local _ = Color3.new(0.2, 0.2, 0.2)
local _ = Enum.FontSize.Size36
local _ = Color3.new(1, 1, 1)
local LocalCF = CFrame.new(0, 0, -7) * CFrame.Angles(0, math.pi, 0)
local _ = CreateFunction("ImageLabel")({
	Name = "EmptySelectionImage",
	Image = "",
	BackgroundTransparency = 1,
	ImageTransparency = 1
})
local Dialog = Panel3D.Get("Dialog")
Dialog:SetType(Panel3D.Type.Fixed)
Dialog.localCF = LocalCF
Dialog:SetCanFade(true)
local v1 = 0
local T = {}
local Flag = false
local A = 0

local function positionDialogPanel(p1)
	-- upvalues: v1 (ref), UserInputService (copy), Dialog (copy), LocalCF (copy)
	v1 = p1
	Dialog.localCF = CFrame.new(UserInputService:GetUserCFrame(Enum.UserCFrame.Head).p) * CFrame.Angles(0, p1, 0) * LocalCF
end

function Dialog:CalculateTransparency(): number
	-- upvalues: UserInputService (copy), A (ref), v1 (ref), Flag (ref)
	local UserCFrame = UserInputService:GetUserCFrame(Enum.UserCFrame.Head)
	local ScaledLookVector = UserCFrame.lookVector * Vector3.new(1, 0, 1)
	local AsinResult = math.asin(UserCFrame.lookVector.Y)
	local _Vector3 = Vector3.new(math.cos(A + v1 + math.pi / 2), 0, -math.sin(A + v1 + math.pi / 2))
	
	if math.abs(AsinResult) > 0.767944870877505 then
		Flag = true
	end
	return (math.min(math.max(0, (math.acos((ScaledLookVector:Dot(_Vector3))) - 0.6544984694978736) / 0.11344640137963136), 1))
end

local function updatePanelPosition()
	-- upvalues: UserInputService (copy), A (ref), Flag (ref), v1 (ref), Dialog (copy), LocalCF (copy)
	local ScaledLookVector = UserInputService:GetUserCFrame(Enum.UserCFrame.Head).lookVector * Vector3.new(1, 0, 1)
	local AngleRemainder = (math.atan2(-ScaledLookVector.Z, ScaledLookVector.X) - math.pi / 2) % math.tau
	local NewFlooredAngleRemainder = A + math.floor(AngleRemainder / math.pi / 2 + 0.5) * math.pi / 2
	
	if Flag then
		Flag = false
		A = AngleRemainder
	end
	v1 = NewFlooredAngleRemainder
	Dialog.localCF = CFrame.new(UserInputService:GetUserCFrame(Enum.UserCFrame.Head).p) * CFrame.Angles(0, NewFlooredAngleRemainder, 0) * LocalCF
end

function dialogPanelRenderUpdate()
	-- upvalues: Dialog (copy), Flag (ref), updatePanelPosition (copy), T (ref)
	if Dialog.transparency == 1 or Flag then
		updatePanelPosition()
	end
	local A = 1 - Dialog.transparency
	
	for Object, Value in pairs(T) do
		local BackgroundTransparency = 1 - Value * A
		
		if Object:IsA("TextLabel") or Object:IsA("TextButton") then
			Object.TextTransparency = BackgroundTransparency
		elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
			Object.ImageTransparency = BackgroundTransparency
		elseif Object:IsA("Frame") then
			Object.BackgroundTransparency = BackgroundTransparency
		end
	end
end

local List = {}
local DescendantAddedConnection = nil
local v2 = nil

local function updatePanel()
	-- upvalues: List (copy), v2 (ref), Dialog (copy), T (ref), DescendantAddedConnection (ref), Flag (ref), updatePanelPosition (copy)
	local Item = List[1]
	
	if v2 and v2.content then
		v2.content.Parent = nil
	end
	if Item and Item.content then
		Item.content.Parent = Dialog:GetGUI()
		v2 = Item
		local AbsoluteSize = Item.content.AbsoluteSize
		Dialog:ResizePixels(AbsoluteSize.X, AbsoluteSize.Y, 100)
		Flag = true
		updatePanelPosition()
		Dialog:SetVisible(true)
		T = {}
		
		local function search(Object)
			-- upvalues: T (upval), search (copy)
			if Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
				T[Object] = 1 - Object.ImageTransparency
			elseif Object:IsA("TextLabel") or Object:IsA("TextButton") then
				T[Object] = 1 - Object.TextTransparency
			elseif Object:IsA("Frame") then
				T[Object] = 1 - Object.BackgroundTransparency
			end
			for _, Child in pairs(Object:GetChildren()) do
				search(Child)
			end
		end
		
		search(Dialog:GetGUI())
		
		if DescendantAddedConnection then
			DescendantAddedConnection:disconnect()
			DescendantAddedConnection = nil
		end
		DescendantAddedConnection = Dialog:GetGUI().DescendantAdded:connect(function(Descendant)
			-- upvalues: search (copy)
			search(Descendant)
		end)
	else
		Dialog:SetVisible(false)
		T = {}
		
		if DescendantAddedConnection then
			DescendantAddedConnection:disconnect()
			DescendantAddedConnection = nil
		end
	end
end

local Module = {}
Module.__index = Module

function Module.new(Content)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.content = Content
	
	return Meta
end

function Module:SetContent(Content)
	if not Content and self.content then
		self.content.Parent = nil
	end
	self.content = Content
end

local Flag1 = false

function Module.Show(p1, p2)
	-- upvalues: Flag1 (ref), RunService (copy), List (copy), updatePanel (copy)
	if not Flag1 then
		Flag1 = true
		RunService:BindToRenderStep("DialogPanel", Enum.RenderPriority.First.Value, dialogPanelRenderUpdate)
	end
	if p2 then
		table.insert(List, 1, p1)
	else
		table.insert(List, p1)
	end
	updatePanel()
end

function Module.Close(p1)
	-- upvalues: List (copy), Flag1 (ref), RunService (copy), updatePanel (copy)
	for i, Value in pairs(List) do
		if Value == p1 then
			table.remove(List, i)
			break
		end
	end
	if Flag1 and #List == 0 then
		Flag1 = false
		RunService:UnbindFromRenderStep("DialogPanel")
	end
	updatePanel()
end

return Module