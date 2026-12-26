-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.3ms ]]

local ContextActionService = game:GetService("ContextActionService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local _ = CFrame.Angles(-0.08726646259971647, 0, 0) * CFrame.new(0, 4, 0) * CFrame.Angles(-0.2617993877991494, 0, 0)
local _Color3 = Color3.new(0.3058823529411765, 0.32941176470588235, 0.3764705882352941)
local _Color3_1 = Color3.new(0.3215686274509804, 0.396078431372549, 0.5529411764705883)
local _Color3_2 = Color3.new(0.0784313725490196, 0.0784313725490196, 0.0784313725490196)
local _Color3_3 = Color3.new(0.2, 0.2, 0.2)
local SelectionImageObject = CreateFunction("ImageLabel")({ BackgroundTransparency = 1, Image = "" })
local _Color3_4 = Color3.new(1, 1, 1)
local Module = {
	ModuleName = "Notifications",
	KeepVRTopbarOpen = true,
	VRIsExclusive = true,
	VRClosesNonExclusive = true,
	UnreadCountChanged = function(...) end,
	SetVisible = nil
}
VRHub:RegisterModule(Module)
local Notifications = Panel3D.Get("Notifications")
local Notifications1 = nil
local NotificationDetails = Panel3D.Get("NotificationDetails")
local FriendRequests = nil

local function IsDeveloperGroupEnabled(): boolean
	return false
end

local T = {}
local List = {}
local Metatable = { __index = T }

function T.new(Panel, Parent, Text)
	-- upvalues: List (copy), CreateFunction (copy), _Color3 (copy), _Color3_4 (copy), _Color3_2 (copy), Metatable (copy)
	local T = {}
	table.insert(List, T)
	T.zeroCF = Panel.localCF
	T.zOffset = 0
	T.isPopping = false
	T.isAnimating = false
	T.tweener = nil
	T.panel = Panel
	T.SetPopOut = nil
	
	function T.panel.OnMouseEnter()
		-- upvalues: List (upval), T (copy)
		for _, Value in pairs(List) do
			if Value ~= T then
				Value:SetPopOut(false)
			end
		end
		T:SetPopOut(true)
	end
	
	T.titlebar = CreateFunction("ImageLabel")({
		Name = "TitlebarBackground",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
		Parent = Parent,
		Position = UDim2.new(0, -1, 0, -1),
		Size = UDim2.new(1, 2, 0, 74),
		ImageColor3 = _Color3,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 10, 10)
	})
	T.titleText = CreateFunction("TextLabel")({
		Name = "TitleText",
		BackgroundTransparency = 1,
		Parent = T.titlebar,
		Position = UDim2.new(0, 1, 0, 1),
		Size = UDim2.new(1, -2, 1, -2),
		Text = Text,
		TextColor3 = _Color3_4,
		Font = Enum.Font.SourceSans,
		FontSize = Enum.FontSize.Size36
	})
	T.content = CreateFunction("ImageLabel")({
		Name = "ContentFrame",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
		ImageTransparency = 0.5,
		Parent = Parent,
		Position = UDim2.new(0, -1, 0, 74),
		Size = UDim2.new(1, 2, 1, -76),
		ImageColor3 = _Color3_2,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 10, 10)
	})
	
	return (setmetatable(T, Metatable))
end

function T.SetTitle(p1, Text)
	p1.titleText.Text = Text
end

function T.AddCloseButton(p1, p2)
	-- upvalues: CreateFunction (copy)
	p1.closeButton = CreateFunction("ImageButton")({
		Name = "CloseButton",
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/Keyboard/close_button_icon.png",
		Parent = p1.titlebar,
		Position = UDim2.new(0, 22, 0, 22),
		Size = UDim2.new(0, 32, 0, 32),
		SelectionImageObject = CreateFunction("ImageButton")({
			Name = "CloseButtonHover",
			BackgroundTransparency = 1,
			Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png",
			Position = UDim2.new(0, -11, 0, -11),
			Size = UDim2.new(1, 22, 1, 22)
		})
	})
	p1.closeButton.MouseButton1Click:connect(p2)
end

function T.TweenZOffsetTo(p1, p2, p3, EaseInOutQuad, p4)
	-- upvalues: UtilityModule (copy)
	if p1.tweener and not p1.tweener:IsFinished() then
		p1.tweener:Cancel()
	end
	p1.tweener = UtilityModule:TweenProperty(p1, "zOffset", p1.zOffset, p2, p3, EaseInOutQuad, p4)
end

function T.AnimateOut(p1, Callback)
	-- upvalues: UtilityModule (copy)
	p1.isAnimating = true
	p1:TweenZOffsetTo(-100, 0.25, UtilityModule:GetEaseInOutQuad(), function()
		-- upvalues: Callback (copy), p1 (copy)
		if Callback then
			Callback()
		end
		p1.isAnimating = false
	end)
end

function T.AnimateIn(GlobalDataStore, Callback)
	-- upvalues: UtilityModule (copy)
	GlobalDataStore.zOffset = -100
	GlobalDataStore:OnUpdate(0)
	GlobalDataStore.isAnimating = true
	GlobalDataStore:TweenZOffsetTo(0, 0.25, UtilityModule:GetEaseInOutQuad(), function()
		-- upvalues: Callback (copy), GlobalDataStore (copy)
		if Callback then
			Callback()
		end
		GlobalDataStore.isAnimating = false
	end)
end

function T.SetPopOut(p1, p2)
	-- upvalues: UtilityModule (copy)
	if p1.isAnimating then return end
	if p2 then
		p1.isPopping = true
		p1:TweenZOffsetTo(0.25, 0.25, UtilityModule:GetEaseInOutQuad(), function()
			-- upvalues: p1 (copy)
			p1.isPopping = false
		end)
	else
		p1.isPopping = true
		p1:TweenZOffsetTo(0, 0.25, UtilityModule:GetEaseInOutQuad(), function()
			-- upvalues: p1 (copy)
			p1.isPopping = false
		end)
	end
end

function T.OnUpdate(p1, _)
	-- upvalues: _Color3 (copy), _Color3_1 (copy)
	p1.panel.localCF = p1.zeroCF * CFrame.new(0, 0, p1.zOffset)
	p1.panel.needsLocalPositionUpdate = p1.isAnimating or p1.isPopping
	
	if p1.isPopping then
		p1.titlebar.ImageColor3 = _Color3:lerp(_Color3_1, (math.max(0, (math.min(1, p1.zOffset / 0.25)))))
	end
end

Notifications:SetType(Panel3D.Type.Standard)
Notifications:SetVisible(false)
Notifications:SetCanFade(false)
Notifications:ResizeStuds(2.277333324, 3.5, 150)
local Parent = CreateFunction("TextButton")({
	Name = "NotificationsListFrame",
	BackgroundTransparency = 1,
	Text = "",
	Selectable = true,
	Parent = Notifications:GetGUI(),
	Position = UDim2.new(0, 0, 0, 0),
	Size = UDim2.new(1, -4, 1, 0),
	SelectionImageObject = SelectionImageObject
})
Notifications1 = T.new(Notifications, Parent, "Notifications")
Notifications1:AddCloseButton(function()
	-- upvalues: Module (copy)
	Module:SetVisible(false)
end)

function Notifications:OnUpdate(p1)
	-- upvalues: Notifications1 (ref)
	Notifications1:OnUpdate(p1)
end

NotificationDetails:SetType(Panel3D.Type.Standard)
NotificationDetails:SetVisible(false)
NotificationDetails:SetCanFade(false)
NotificationDetails:ResizeStuds(3.4159999859999997, 3.5, 150)
local Parent1 = CreateFunction("TextButton")({
	Name = "NotificationsDetailFrame",
	BackgroundTransparency = 1,
	Text = "",
	Selectable = true,
	Parent = NotificationDetails:GetGUI(),
	Position = UDim2.new(0, 0, 0, 0),
	Size = UDim2.new(1, 0, 1, 0),
	SelectionImageObject = SelectionImageObject
})
FriendRequests = T.new(NotificationDetails, Parent1, "Friend Requests")

function NotificationDetails:OnUpdate(p1)
	-- upvalues: FriendRequests (ref)
	FriendRequests:OnUpdate(p1)
end

local T1 = {}
local List1 = {}

local function groupSort(A, B): boolean
	return A.order < B.order
end

local v1 = nil

local function layoutNotificationsGroups()
	-- upvalues: List1 (copy), Notifications (copy), v1 (ref)
	local YOffset = 20
	
	for _, Value in ipairs(List1) do
		if #Value.notifications > 0 then
			local NewSmallest = (math.min(3, #Value.notifications) - 1) * 20 + 80
			Value.frame.Position = UDim2.new(0.07500000000000001, 0, 0, YOffset)
			Value.frame.Size = UDim2.new(0.85, -40, 0, NewSmallest)
			YOffset = YOffset + NewSmallest + 20
			
			if Value.notificationsDirty then
				Value.notificationsDirty = false
				local XOffset = 0
				local A = 0
				local CountNotifications = #Value.notifications
				
				if CountNotifications > 0 then
					local Largest = math.max(1, CountNotifications - 3 + 1)
					
					for i = 1, CountNotifications do
						local Notification = Value.notifications[i]
						
						if Largest <= i then
							Notification.frame.Visible = true
							Notification.frame.Position = UDim2.new(0, XOffset, 0, XOffset)
							XOffset += 20
							local _ = Notifications:SetSubpanelDepth(Notification.frame, A)
							A += 0.25
						else
							Notification.frame.Visible = false
						end
					end
					if v1 == Value then
						local Largest1 = math.max(1, CountNotifications - 2 + 1)
						local YScale = 0
						
						for i = 1, CountNotifications do
							local Notification = Value.notifications[i]
							
							if Largest1 <= i then
								Notification.detailsFrame.Visible = true
								Notification.detailsFrame.Position = UDim2.new(0, 20, YScale, 20)
								Notification.detailsFrame.Size = UDim2.new(1, -40, 0.5, -40)
								YScale += 0.5
							else
								Notification.detailsFrame.Visible = false
							end
						end
					end
				end
			end
		end
	end
end

local T11 = {}
local Metatable1 = { __index = T11 }

function T11.new(Key, Title, Order)
	-- upvalues: Metatable1 (copy), CreateFunction (copy), Notifications1 (ref), T1 (copy), List1 (copy)
	local Meta = setmetatable({}, Metatable1)
	Meta.key = Key
	Meta.title = Title
	Meta.order = Order
	Meta.notifications = {}
	Meta.notificationsDirty = false
	Meta.frame = CreateFunction("Frame")({
		Name = "NotificationGroup",
		BackgroundTransparency = 1,
		Parent = Notifications1.content
	})
	Meta.detailsFrame = CreateFunction("Frame")({
		Parent = nil,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0)
	})
	T1[Key] = Meta
	table.insert(List1, Meta)
	
	return Meta
end

function T11.Deactivate(p1)
	-- upvalues: NotificationDetails (copy)
	p1.detailsFrame.Parent = nil
	
	for _, Child in pairs(p1.detailsFrame:GetChildren()) do
		NotificationDetails:RemoveSubpanel(Child)
	end
end

function T11.SwitchTo(p2)
	-- upvalues: FriendRequests (ref), T1 (copy), v1 (ref)
	FriendRequests:SetTitle(p2.title)
	
	for _, Value in pairs(T1) do
		if Value ~= p2 then
			Value:Deactivate()
		end
	end
	p2.detailsFrame.Parent = FriendRequests.content
	v1 = p2
	p2.notificationsDirty = true
end

function T11.BringNotificationToFront(p3, Notification)
	-- upvalues: v1 (ref), layoutNotificationsGroups (copy)
	if v1 ~= p3 then
		p3:SwitchTo()
	end
	if #p3.notifications ~= 0 and Notification == p3.notifications[#p3.notifications] then
		layoutNotificationsGroups()
		
		return
	end
	for i, Notification1 in ipairs(p3.notifications) do
		if Notification1 == Notification then
			table.remove(p3.notifications, i)
			break
		end
	end
	table.insert(p3.notifications, Notification)
	p3.notificationsDirty = true
	layoutNotificationsGroups()
end

function T11.RemoveNotification(p4, p5)
	-- upvalues: Notifications (copy), NotificationDetails (copy), layoutNotificationsGroups (copy)
	for i, Notification in ipairs(p4.notifications) do
		if Notification == p5 then
			table.remove(p4.notifications, i)
			Notifications:RemoveSubpanel(p5.frame)
			NotificationDetails:RemoveSubpanel(p5.detailsFrame)
			p5.detailsFrame:Destroy()
			p5.frame:Destroy()
			p4.notificationsDirty = true
			layoutNotificationsGroups()
			break
		end
	end
end

function T11.GetTopNotification(p6)
	local CountNotifications = #p6.notifications
	
	return if CountNotifications <= 0 then nil else p6.notifications[CountNotifications]
end

T11.new("Friends", "Friends", 1)
T11.new("BadgeAwards", "Badges", 2)
T11.new("PlayerPoints", "Points", 3)
table.sort(List1, groupSort)

local function doCallback(Callback: (any) -> (), ...)
	if not Callback then return end
	if type(Callback) == "function" then
		Callback(...)
		
		return
	end
	if Callback:IsA("BindableEvent") then
		Callback:Fire(...)
		
		return
	end
	if Callback:IsA("BindableFunction") then
		Callback:Invoke(...)
	end
end

local T2 = {}
local Metatable2 = { __index = T2 }

function T2.new(Group, p6)
	-- upvalues: Metatable2 (copy), CreateFunction (copy), SelectionImageObject (copy), _Color3_3 (copy), _Color3_4 (copy), NotificationDetails (copy), doCallback (copy), layoutNotificationsGroups (copy)
	local Meta = setmetatable({}, Metatable2)
	Meta.group = Group
	Meta.frame = CreateFunction("ImageButton")({
		BackgroundTransparency = 1,
		Parent = Group.frame,
		Size = UDim2.new(1, 0, 0, 80),
		SelectionImageObject = SelectionImageObject
	})
	Meta.frame.MouseButton1Click:connect(function()
		-- upvalues: Meta (copy)
		Meta:OnClicked()
	end)
	Meta.background = CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/vr/rectBackgroundWhite.png",
		ImageTransparency = 0.1,
		Parent = Meta.frame,
		Position = UDim2.new(0, -1, 0, -1),
		Size = UDim2.new(1, 2, 1, 2),
		ImageColor3 = _Color3_3,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 10, 10)
	})
	Meta.imageBackground = CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/VR/circleWhite.png",
		Parent = Meta.frame,
		Position = UDim2.new(0, 5, 0, 5),
		Size = UDim2.new(0, 70, 0, 70),
		ImageColor3 = p6.imgBackgroundColor or Color3.new(1, 1, 1)
	})
	Meta.image = CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		Parent = Meta.imageBackground,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Image = p6.Image
	})
	Meta.text = CreateFunction("TextLabel")({
		BackgroundTransparency = 1,
		TextWrapped = true,
		Parent = Meta.frame,
		Position = UDim2.new(0, 80, 0, 0),
		Size = UDim2.new(1, -80, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = if p6.Title and p6.Text then ("%s\n%s"):format(p6.Title, p6.Text) else p6.Text,
		Font = Enum.Font.SourceSans,
		FontSize = Enum.FontSize.Size18,
		TextColor3 = _Color3_4
	})
	Meta.detailsFrame = CreateFunction("Frame")({ BackgroundTransparency = 1, Parent = Group.detailsFrame })
	Meta.detailsFrame.MouseEnter:connect(function()
		-- upvalues: NotificationDetails (upval), Meta (copy)
		NotificationDetails:SetSubpanelDepth(Meta.detailsFrame, 0.25)
	end)
	Meta.detailsFrame.MouseLeave:connect(function()
		-- upvalues: NotificationDetails (upval), Meta (copy)
		NotificationDetails:SetSubpanelDepth(Meta.detailsFrame, 0)
	end)
	Meta.detailsBackground = CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
		ImageTransparency = 0.1,
		Parent = Meta.detailsFrame,
		Position = UDim2.new(0, -1, 0, -1),
		Size = UDim2.new(1, 2, 1, 2),
		ImageColor3 = Color3.new(0.2, 0.2, 0.2),
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 10, 10)
	})
	Meta.detailsIconBackground = CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		Image = "rbxasset://textures/ui/VR/circleWhite.png",
		Parent = Meta.detailsFrame,
		Position = UDim2.new(0, 20, 0, 10),
		Size = UDim2.new(0, 80, 0, 80),
		ImageColor3 = p6.imgBackgroundColor or Color3.new(1, 1, 1)
	})
	Meta.detailsIcon = CreateFunction("ImageLabel")({
		BackgroundTransparency = 1,
		Parent = Meta.detailsIconBackground,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Image = p6.Image
	})
	Meta.detailsText = CreateFunction("TextLabel")({
		BackgroundTransparency = 1,
		TextWrapped = true,
		Parent = Meta.detailsFrame,
		Position = UDim2.new(0, 110, 0, 10),
		Size = UDim2.new(1, -120, 0, 90),
		Text = p6.DetailText or p6.Title,
		TextColor3 = _Color3_4,
		TextXAlignment = Enum.TextXAlignment.Left,
		Font = Enum.Font.SourceSansBold,
		FontSize = Enum.FontSize.Size36
	})
	
	local function createButton(XScale, XScale1, Button1Text)
		-- upvalues: CreateFunction (upval), Meta (copy), SelectionImageObject (upval), _Color3_4 (upval)
		local Parent = CreateFunction("ImageButton")({
			BackgroundTransparency = 1,
			Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButton.png",
			Parent = Meta.detailsFrame,
			Position = UDim2.new(XScale, 0, 0.55, 0),
			Size = UDim2.new(XScale1, 0, 0.29, 0),
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(8, 6, 46, 44),
			SelectionImageObject = SelectionImageObject
		})
		local v2 = CreateFunction("TextLabel")({
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, -6),
			Text = Button1Text,
			TextColor3 = _Color3_4,
			Font = Enum.Font.SourceSansBold,
			FontSize = Enum.FontSize.Size24
		})
		v2.Parent = Parent
		Parent.SelectionGained:connect(function()
			-- upvalues: Parent (copy)
			Parent.Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButtonSelected.png"
		end)
		Parent.SelectionLost:connect(function()
			-- upvalues: Parent (copy)
			Parent.Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButton.png"
		end)
		
		return Parent, v2
	end
	
	if p6.Button1Text and p6.Button2Text then
		local Button, Button2 = createButton(0.07, 0.415, p6.Button1Text)
		Meta.detailsButton1 = Button
		Meta.detailsButton1Text = Button2
		local Button1, Button2_1 = createButton(0.511, 0.415, p6.Button2Text)
		Meta.detailsButton2 = Button1
		Meta.detailsButton2Text = Button2_1
		Meta.detailsButton1.MouseButton1Click:connect(function()
			-- upvalues: doCallback (upval), p6 (copy), Meta (copy)
			doCallback(p6.Callback, p6.Button1Text)
			Meta:Dismiss()
		end)
		Meta.detailsButton2.MouseButton1Click:connect(function()
			-- upvalues: doCallback (upval), p6 (copy), Meta (copy)
			doCallback(p6.Callback, p6.Button2Text)
			Meta:Dismiss()
		end)
	elseif not p6.button2Text then
		local Button3, Button2_2 = createButton(0.07, 0.86, p6.Button1Text or "Dismiss")
		Meta.detailsButton1 = Button3
		Meta.detailsButton1Text = Button2_2
		Meta.detailsButton1.MouseButton1Click:connect(function()
			-- upvalues: doCallback (upval), p6 (copy), Meta (copy)
			doCallback(p6.Callback, p6.Button1Text)
			Meta:Dismiss()
		end)
	end
	table.insert(Group.notifications, Meta)
	Group.notificationsDirty = true
	layoutNotificationsGroups()
	
	return Meta
end

function T2.OnClicked(p6)
	-- upvalues: layoutNotificationsGroups (copy)
	p6.group:SwitchTo()
	layoutNotificationsGroups()
end

function T2.Dismiss(p6)
	p6.group:RemoveNotification(p6)
end

local T3 = {}
local Visible = false
local Count = 0
RobloxGui:WaitForChild("SendNotificationInfo").Event:connect(function(p6)
	-- upvalues: T1 (copy), T2 (copy), Visible (ref), Count (ref), Module (copy)
	local Entry = p6.GroupName and T1[p6.GroupName]
	
	if not Entry then return end
	T2.new(Entry, p6)
	
	if not Visible then
		Count += 1
		Module.UnreadCountChanged(Count)
	end
end)

local function onMenuCloseShortcut(_, UserInputState, _)
	-- upvalues: Module (copy)
	if UserInputState == Enum.UserInputState.Begin then
		Module:SetVisible(false)
	end
end

Module.VisibilityStateChanged = CreateFunction("BindableEvent")({ Name = "VisibilityStateChanged" })

function Module:GetNumberOfPendingNotifications(): number
	-- upvalues: T3 (copy)
	return #T3
end

function Module:IsVisible()
	-- upvalues: Visible (ref)
	return Visible
end

function Module:SetVisible(Value)
	-- upvalues: Visible (ref), Panel3D (copy), Count (ref), Module (copy), Notifications (copy), Notifications1 (ref), NotificationDetails (copy), FriendRequests (ref), ContextActionService (copy), onMenuCloseShortcut (copy), VRHub (copy)
	if Visible == Value then return end
	Visible = Value
	Panel3D.Get("Topbar3D"):SetCanFade(not Value)
	
	if Value then
		Count = 0
		Module.UnreadCountChanged(Count)
		Notifications.localCF = CFrame.new(-1.7079999929999998, 0, 0)
		Notifications1.zeroCF = Notifications.localCF
		Notifications1:AnimateIn(nil)
		NotificationDetails.localCF = CFrame.new(1.138666662, 0, 0)
		FriendRequests.zeroCF = NotificationDetails.localCF
		FriendRequests:AnimateIn(nil)
		Notifications:SetVisible(true)
		NotificationDetails:SetVisible(true)
		ContextActionService:BindCoreAction("NotificationsMenuCloseShortcut", onMenuCloseShortcut, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart)
		VRHub:FireModuleOpened(Module.ModuleName)
	else
		spawn(function()
			-- upvalues: Notifications1 (upval), Notifications (upval), FriendRequests (upval), NotificationDetails (upval)
			Notifications1:AnimateOut(function()
				-- upvalues: Notifications (upval)
				Notifications:SetVisible(false)
			end)
			FriendRequests:AnimateOut(function()
				-- upvalues: NotificationDetails (upval)
				NotificationDetails:SetVisible(false)
			end)
		end)
		ContextActionService:UnbindCoreAction("NotificationsMenuCloseShortcut")
		VRHub:FireModuleClosed(Module.ModuleName)
	end
	Module.VisibilityStateChanged:Fire(Value)
end

VRHub.ModuleOpened.Event:connect(function(ModuleName, _, _, _)
	-- upvalues: Module (copy)
	if ModuleName ~= Module.ModuleName then
		Module:SetVisible(false)
	end
end)

return Module