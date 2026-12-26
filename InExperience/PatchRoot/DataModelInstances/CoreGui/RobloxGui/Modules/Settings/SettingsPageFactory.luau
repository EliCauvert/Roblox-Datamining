-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.6ms ]]

local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local TweenService = game:GetService("TweenService")
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local ThemeModule = require(RobloxGui.Modules.Settings.Theme)
local AppCommonLibModule = require(CorePackages.Workspace.Packages.AppCommonLib)
local CreateFunction = AppCommonLibModule.Create
local Signal = AppCommonLibModule.Signal
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlagsModule.FFlagResponsiveUnitsDeprecateTenFoot
local NoFFlagResponsiveUnitsDeprecateTenFoot: boolean = require(RobloxGui.Modules.TenFootInterface):IsEnabled() and not FFlagResponsiveUnitsDeprecateTenFoot
local GetFFlagFixIGMTabTransitionsModule = require(script.Parent.Flags.GetFFlagFixIGMTabTransitions)
local FFlagIEMFocusNavSupportNewButtonsModule = require(script.Parent.Flags.FFlagIEMFocusNavSupportNewButtons)
local FFlagIEMTabFocusNav = SharedFlagsModule.FFlagIEMTabFocusNav
local IsSideSheetEnabledModule = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)

local function Initialize()
	-- upvalues: IsSideSheetEnabledModule (copy), Signal (copy), FFlagIEMTabFocusNav (copy), CreateFunction (copy), UtilityModule (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), ThemeModule (copy), GuiService (copy), FFlagIEMFocusNavSupportNewButtonsModule (copy), CoreGui (copy), UserGameSettings (copy), GetFFlagFixIGMTabTransitionsModule (copy), TweenService (copy)
	local Data = {
		HubRef = nil,
		LastSelectedObject = nil,
		TabPosition = 0,
		Active = false,
		OpenStateChangedCount = 0,
		ShouldShowBottomBar = not IsSideSheetEnabledModule,
		ShouldShowHubBar = true,
		ShouldDisableDefaultScroll = false,
		IsPageClipped = true,
		SelectARow = nil,
		LastSelectableObjectsUpdated = Signal.new(),
		LastSelectableObjects = {},
		PageNextSelectionDown = nil
	}
	
	if FFlagIEMTabFocusNav then
		Data.FirstSelectableObjectsUpdated = Signal.new()
		Data.FirstSelectableObjects = {}
	end
	local T = {}
	local Flag = false
	Data.TabHeader = CreateFunction("TextButton")({
		Name = "Header",
		Text = "",
		BackgroundTransparency = 1,
		Size = UDim2.new(0.2, 0, 1, 0),
		Position = UDim2.new(0, 0, 0, 0),
		Selectable = if FFlagIEMTabFocusNav then true else false
	})
	
	if UtilityModule:IsSmallTouchScreen() then
		Data.TabHeader.Size = UDim2.new(0, 84, 1, 0)
	elseif NoFFlagResponsiveUnitsDeprecateTenFoot then
		Data.TabHeader.Size = UDim2.new(0, 220, 1, 0)
	end
	if FFlagIEMTabFocusNav then
		local function switchToPage()
			-- upvalues: Data (copy)
			if Data.HubRef and Data.HubRef.Pages.CurrentPage ~= Data then
				Data.HubRef:SwitchToPage(Data, true)
			end
		end
		
		Data.TabHeader.Activated:connect(switchToPage)
		Data.TabHeader.SelectionGained:connect(switchToPage)
	else
		Data.TabHeader.MouseButton1Click:connect(function()
			-- upvalues: Data (copy)
			if Data.HubRef then
				Data.HubRef:SwitchToPage(Data, true)
			end
		end)
	end
	local Label = CreateFunction("TextLabel")({
		Name = "Icon",
		BackgroundTransparency = 1,
		Text = "",
		TextScaled = true,
		TextTransparency = 0.5,
		Size = UDim2.new(0.5, 0, 0.5, 0),
		Position = UDim2.new(0, 10, 0.5, -18),
		TextColor3 = Color3.new(1, 1, 1),
		Parent = Data.TabHeader
	})
	local _ = CreateFunction("UIAspectRatioConstraint")({
		Name = "AspectRatioConstraint",
		AspectRatio = 1,
		Parent = Label
	})
	local Label1 = CreateFunction("TextLabel")({
		Name = "Title",
		Text = "",
		BackgroundTransparency = 1,
		TextTransparency = 0.5,
		Font = ThemeModule.font(Enum.Font.SourceSansBold, "Button"),
		TextColor3 = Color3.new(1, 1, 1),
		Size = UDim2.new(1.05, 0, 1, 0),
		Position = UDim2.new(1.2, ThemeModule.TabHeaderIconPadding, 0, -2),
		TextXAlignment = Enum.TextXAlignment.Left
	})
	Label1.TextSize = ThemeModule.textSize(24)
	local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
	UITextSizeConstraint.MaxTextSize = ThemeModule.textSize(24)
	Label1.Parent = Label
	
	if UtilityModule:IsPortrait() and UtilityModule:IsSmallTouchScreen() then
		UITextSizeConstraint.Parent = Label1
	end
	if UtilityModule:IsSmallTouchScreen() then
		Label1.TextSize = ThemeModule.textSize(18)
		UITextSizeConstraint.MaxTextSize = ThemeModule.textSize(18)
	elseif NoFFlagResponsiveUnitsDeprecateTenFoot then
		Label1.TextSize = ThemeModule.textSize(48)
		UITextSizeConstraint.MaxTextSize = ThemeModule.textSize(48)
	end
	local _ = CreateFunction("ImageLabel")({
		Name = "TabSelection",
		Visible = false,
		BorderSizePixel = 0,
		BackgroundColor3 = ThemeModule.color("TabSelection"),
		BackgroundTransparency = ThemeModule.transparency("TabSelection"),
		Size = UDim2.new(1, -2, 0, 2),
		Position = UDim2.new(0, 3, 1, -2),
		Parent = Data.TabHeader
	})
	local Parent = CreateFunction("Frame")({
		Name = "TabLabel",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		Parent = Data.TabHeader
	})
	CreateFunction("UIListLayout")({
		Name = "Layout",
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 10),
		Parent = Parent
	})
	Label.Parent = Parent
	Label1.Parent = Parent
	Label1.Size = UDim2.new(0, 0, 0, 0)
	Label1.AutomaticSize = Enum.AutomaticSize.XY
	UtilityModule:OnResized(Data.TabHeader, function()
		-- upvalues: Data (copy), UtilityModule (upval), Label (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (upval), ThemeModule (upval), Parent (copy), Label1 (copy)
		if not Data.TabHeader then return end
		if UtilityModule:IsSmallTouchScreen() then
			Label.Size = UDim2.new(0, 34, 0, 28)
		elseif NoFFlagResponsiveUnitsDeprecateTenFoot then
			Label.Size = UDim2.new(0, 88, 0, 74)
		else
			local IconSize = ThemeModule.getIconSize(ThemeModule.IconSize.Medium)
			Label.Size = UDim2.fromOffset(IconSize, IconSize)
		end
		local Layout = Parent.Layout
		
		if UtilityModule:IsPortrait() then
			if UtilityModule:IsSmallTouchScreen() then
				Label1.FontSize = ThemeModule.fontSize(Enum.FontSize.Size14)
			end
			Label.Size = UDim2.new(0, 22, 0, 22)
			Layout.FillDirection = Enum.FillDirection.Vertical
			Layout.Padding = UDim.new(0, 0)
		else
			if UtilityModule:IsSmallTouchScreen() then
				Label1.FontSize = ThemeModule.fontSize(Enum.FontSize.Size18)
			end
			Layout.FillDirection = Enum.FillDirection.Horizontal
			Layout.Padding = UDim.new(0, 10)
		end
		Label.Size = UDim2.fromOffset(Label.Size.X.Offset * 2 / 3, Label.Size.Y.Offset * 2 / 3)
	end)
	Data.Page = CreateFunction("Frame")({
		Name = "Page",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	})
	CreateFunction("UIPadding")({
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 11),
		Parent = Data.Page
	})
	Data.PageListLayout = CreateFunction("UIListLayout")({
		Name = "RowListLayout",
		FillDirection = Enum.FillDirection.Vertical,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = Data.Page
	})
	Data.Page.SelectionGroup = true
	Data.Displaying = Instance.new("BindableEvent")
	Data.Displaying.Name = "Displaying"
	Data.Displayed = Instance.new("BindableEvent")
	Data.Displayed.Name = "Displayed"
	Data.Displayed.Event:connect(function()
		-- upvalues: Data (copy)
		if Data.HubRef.Shield.Visible then
			Data:SelectARow()
		end
	end)
	Data.Hidden = Instance.new("BindableEvent")
	Data.Hidden.Event:connect(function()
		-- upvalues: GuiService (upval), Data (copy)
		if GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(Data.Page) then
			GuiService.SelectedCoreObject = nil
		end
	end)
	Data.Hidden.Name = "Hidden"
	
	function Data:getValueChangerFrame(ValueChanger)
		return if type(ValueChanger) == "table" then ValueChanger.SliderFrame and ValueChanger.SliderFrame or (ValueChanger.SelectorFrame or ValueChanger.DropDownFrame) else ValueChanger
	end
	
	function Data:SelectARow(p1)
		-- upvalues: FFlagIEMTabFocusNav (upval), GuiService (upval), Data (copy), T (copy), FFlagIEMFocusNavSupportNewButtonsModule (upval), CoreGui (upval)
		if FFlagIEMTabFocusNav and not p1 and GuiService.SelectedCoreObject == Data.TabHeader then return end
		if p1 or not GuiService.SelectedCoreObject or not GuiService.SelectedCoreObject:IsDescendantOf(Data.Page) then
			if Data.LastSelectedObject then
				GuiService.SelectedCoreObject = Data.LastSelectedObject
				
				return
			end
			if T and #T > 0 then
				local LayoutOrder = math.huge
				local ValueChanger = T[1].ValueChanger
				
				for _, Value in T do
					if Value.SelectionFrame and Value.SelectionFrame.LayoutOrder < LayoutOrder then
						LayoutOrder = Value.SelectionFrame.LayoutOrder
						ValueChanger = Value
					end
				end
				GuiService.SelectedCoreObject = Data:getValueChangerFrame(ValueChanger.ValueChanger)
			elseif Data.PageNextSelectionDown and (not FFlagIEMFocusNavSupportNewButtonsModule or Data.PageNextSelectionDown:IsDescendantOf(CoreGui)) then
				GuiService.SelectedCoreObject = Data.PageNextSelectionDown
			end
		end
	end
	
	function Data:Display(Parent, p2)
		-- upvalues: Data (copy), Label (copy), Label1 (copy), UserGameSettings (upval), GetFFlagFixIGMTabTransitionsModule (upval), Flag (ref), TweenService (upval)
		Data.OpenStateChangedCount += 1
		
		if Data.TabHeader then
			Data.TabHeader.TabSelection.Visible = true
			Label.TextTransparency = 0
			Label1.TextTransparency = 0
		end
		Data.Page.Parent = Parent
		Data.Page.Visible = true
		Data.Displaying:Fire()
		local _UDim2 = UDim2.new(0, 0, 0, 0)
		
		local function v33() --[[ Line: 320 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UserGameSettings (upval), Parent (copy), GetFFlagFixIGMTabTransitionsModule (upval), Data (upval), _UDim2 (copy), Flag (upval)
			if UserGameSettings.ReducedMotion then
				Parent.InnerCanvasGroupShow.Visible = false
			end
			if GetFFlagFixIGMTabTransitionsModule() then
				if UserGameSettings.ReducedMotion then
					Parent.InnerCanvasGroupShow.GroupTransparency = 0
				end
				Data.Page.Position = _UDim2
			end
			Data.Page.Visible = true
			Flag = true
			Data.Displayed:Fire()
		end
		
		if p2 then
			Data.Page.Position = _UDim2
			v33()
		elseif UserGameSettings.ReducedMotion then
			Data.Page.Position = _UDim2
			Parent.InnerCanvasGroupShow.GroupTransparency = 1
			Parent.InnerCanvasGroupShow.Visible = true
			Data.Page.Parent = Parent.InnerCanvasGroupShow
			Data.Page.Visible = true
			local Tween = TweenService:Create(Parent.InnerCanvasGroupShow, TweenInfo.new(0.25), { GroupTransparency = 0 })
			Tween:Play()
			Tween.Completed:Connect(function()
				-- upvalues: Data (upval), Parent (copy), UserGameSettings (upval), GetFFlagFixIGMTabTransitionsModule (upval), _UDim2 (copy), Flag (upval), v33 (copy)
				Data.Page.Parent = Parent
				v33()
			end)
		else
			Data.Page:TweenPositionInternal(_UDim2, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.1, true, v33)
		end
	end
	
	function Data:Hide(p2: number, p3, p4, p5, Parent, p6)
		-- upvalues: Data (copy), Label (copy), Label1 (copy), UserGameSettings (upval), Flag (ref), TweenService (upval)
		Data.OpenStateChangedCount += 1
		
		if Data.TabHeader then
			Data.TabHeader.TabSelection.Visible = false
			Label.TextTransparency = 0.5
			Label1.TextTransparency = 0.5
		end
		if Data.Page.Parent then
			local _UDim2 = UDim2.new(1 * p2, 0, 0, 0)
			
			local function v36() --[[ Line: 377 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: UserGameSettings (upval), p6 (copy), Parent (copy), Data (upval), p3 (copy), Flag (upval)
				if UserGameSettings.ReducedMotion and p6 then
					Parent.InnerCanvasGroupHide.Visible = false
				end
				Data.Page.Visible = false
				Data.Page.Position = UDim2.new(Data.TabPosition - p3, 0, 0, 0)
				Flag = false
				Data.Hidden:Fire()
			end
			
			local function tweenGroupTransparency()
				-- upvalues: p4 (copy), Data (upval), _UDim2 (copy), UserGameSettings (upval), p6 (copy), Parent (copy), p3 (copy), Flag (upval), TweenService (upval), v36 (copy)
				if p4 then
					Data.Page.Position = _UDim2
					v36()
				elseif UserGameSettings.ReducedMotion and p6 then
					Parent.InnerCanvasGroupHide.GroupTransparency = 0
					Parent.InnerCanvasGroupHide.Visible = true
					Data.Page.Parent = Parent.InnerCanvasGroupHide
					local Tween = TweenService:Create(Parent.InnerCanvasGroupHide, TweenInfo.new(0.25), { GroupTransparency = 1 })
					Tween:Play()
					Tween.Completed:Connect(function()
						-- upvalues: Data (upval), Parent (upval), _UDim2 (upval), UserGameSettings (upval), p6 (upval), p3 (upval), Flag (upval), v36 (upval)
						Data.Page.Parent = Parent
						Data.Page.Position = _UDim2
						v36()
					end)
				else
					Data.Page:TweenPositionInternal(_UDim2, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, v36)
				end
			end
			
			if p5 then
				local OpenStateChangedCount = Data.OpenStateChangedCount
				delay(p5, function()
					-- upvalues: OpenStateChangedCount (copy), Data (upval), tweenGroupTransparency (copy)
					if OpenStateChangedCount == Data.OpenStateChangedCount then
						tweenGroupTransparency()
					end
				end)
			else
				tweenGroupTransparency()
			end
		end
	end
	
	function Data:GetDisplayed()
		-- upvalues: Flag (ref)
		return Flag
	end
	
	function Data:GetVisibility()
		-- upvalues: Data (copy)
		return Data.Page.Parent
	end
	
	function Data:GetTabHeader()
		-- upvalues: Data (copy)
		return Data.TabHeader
	end
	
	function Data:GetRows()
		-- upvalues: T (copy)
		return T
	end
	
	function Data:SetHub(HubRef)
		-- upvalues: Data (copy), T (copy)
		Data.HubRef = HubRef
		
		for _, Value in next, T do
			if type(Value.ValueChanger) == "table" then
				Value.ValueChanger.HubRef = Data.HubRef
			end
		end
	end
	
	function Data:GetSize()
		-- upvalues: Data (copy)
		return Data.Page.AbsoluteSize
	end
	
	function Data:AddRow(SelectionFrame, Label, ValueChanger, p2)
		-- upvalues: T (copy), Data (copy)
		T[#T + 1] = {
			SelectionFrame = SelectionFrame,
			Label = Label,
			ValueChanger = ValueChanger
		}
		local Offset = if SelectionFrame then SelectionFrame.Size.Y.Offset else 0
		
		if p2 then
			Data.Page.Size = UDim2.new(1, 0, 0, Data.Page.Size.Y.Offset + Offset + p2)
		else
			Data.Page.Size = UDim2.new(1, 0, 0, Data.Page.Size.Y.Offset + Offset)
		end
		if Data.HubRef and type(ValueChanger) == "table" then
			ValueChanger.HubRef = Data.HubRef
		end
	end
	
	return Data
end

return {
	CreateNewPage = function(_)
		-- upvalues: Initialize (copy)
		return (Initialize())
	end
}