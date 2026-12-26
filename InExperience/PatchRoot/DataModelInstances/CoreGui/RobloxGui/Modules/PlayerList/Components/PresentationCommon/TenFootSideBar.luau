-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local ClosePlayerDropDownModule = require(Parent.Actions.ClosePlayerDropDown)
local SetPlayerListVisibilityModule = require(Parent.Actions.SetPlayerListVisibility)
local IsNewInGameMenuEnabledModule = require(CoreGui.RobloxGui.Modules.isNewInGameMenuEnabled)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local TenFootSideBar = RoactModule.PureComponent:extend("TenFootSideBar")

function TenFootSideBar.init(p1)
	p1.sideBar = nil
end

function TenFootSideBar:render()
	return nil
end

function TenFootSideBar.openSidebar(p1, SelectedPlayer)
	-- upvalues: RunService (copy), Players (copy), GuiService (copy), RobloxGui (copy), IsNewInGameMenuEnabledModule (copy)
	local IsNotSelectedPlayerMatch: boolean = not RunService:IsStudio() and SelectedPlayer ~= Players.LocalPlayer
	
	if not IsNotSelectedPlayerMatch then
		p1.props.closeSideBar()
		
		return
	end
	local SelectedCoreObject = GuiService.SelectedCoreObject
	local Module = require(RobloxGui.Modules:FindFirstChild("ScreenManager") or RobloxGui.Modules.Shell.ScreenManager)
	local Module1 = require(RobloxGui.Modules:FindFirstChild("LocalizedStrings") or RobloxGui.Modules.Shell.LocalizedStrings)
	
	if not p1.sideBar then
		p1.sideBar = require(RobloxGui.Modules:FindFirstChild("SideBar") or RobloxGui.Modules.Shell.SideBar)()
	end
	p1.sideBar:RemoveAllItems()
	
	if IsNotSelectedPlayerMatch then
		p1.sideBar:AddItem(Module1:LocStringUA("Xbox.Old.ReportPlayer"), function()
			-- upvalues: p1 (copy), GuiService (upval), IsNewInGameMenuEnabledModule (upval), RobloxGui (upval), SelectedPlayer (copy)
			p1.props.closePlayerList()
			GuiService.SelectedCoreObject = nil
			
			if IsNewInGameMenuEnabledModule() then
				require(RobloxGui.Modules.InGameMenuInit).openReportDialog(SelectedPlayer, p1.__componentName)
			else
				require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage):ReportPlayer(SelectedPlayer, p1.__componentName)
			end
		end)
	end
	local ClosedConnection = nil
	ClosedConnection = p1.sideBar.Closed:connect(function()
		-- upvalues: ClosedConnection (ref), p1 (copy), SelectedCoreObject (copy), GuiService (upval)
		ClosedConnection:disconnect()
		p1.props.closeSideBar()
		
		if p1.props.playerListVisible then
			if SelectedCoreObject and SelectedCoreObject.Parent then
				GuiService.SelectedCoreObject = SelectedCoreObject
				
				return
			end
			p1.props.closePlayerList()
			p1.props.openPlayerList()
		end
	end)
	Module:OpenScreen(p1.sideBar, false)
end

function TenFootSideBar.didMount(p1)
	if p1.props.sideBarVisible then
		p1:openSidebar(p1.props.selectedPlayer)
	end
end

function TenFootSideBar.didUpdate(p1, p2)
	if p1.props.sideBarVisible and p1.props.sideBarVisible ~= p2.sideBarVisible then
		p1:openSidebar(p1.props.selectedPlayer)
	end
end

return RoactRoduxModule.connect(function(p1)
	return {
		selectedPlayer = p1.playerDropDown.selectedPlayer,
		sideBarVisible = p1.displayOptions.isTenFootInterface and p1.playerDropDown.isVisible,
		playerListVisible = p1.displayOptions.isVisible
	}
end, function(Callback)
	-- upvalues: ClosePlayerDropDownModule (copy), SetPlayerListVisibilityModule (copy)
	return {
		closeSideBar = function()
			-- upvalues: Callback (copy), ClosePlayerDropDownModule (upval)
			return Callback(ClosePlayerDropDownModule())
		end,
		closePlayerList = function()
			-- upvalues: Callback (copy), SetPlayerListVisibilityModule (upval)
			return Callback(SetPlayerListVisibilityModule(false))
		end,
		openPlayerList = function()
			-- upvalues: Callback (copy), SetPlayerListVisibilityModule (upval)
			return Callback(SetPlayerListVisibilityModule(true))
		end
	}
end)(TenFootSideBar)