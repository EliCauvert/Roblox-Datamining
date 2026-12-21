local Success, Result = pcall(function()
	local PreviewBuildStamp = Instance.new("ScreenGui")
	PreviewBuildStamp.Name = "PreviewBuildStamp"
	PreviewBuildStamp.DisplayOrder = 999999
	PreviewBuildStamp.IgnoreGuiInset = true
	local Label = Instance.new("TextLabel")
	Label.AnchorPoint = Vector2.new(0, 1)
	Label.Position = UDim2.new(0, 8, 1, -8)
	Label.AutomaticSize = Enum.AutomaticSize.XY
	Label.BackgroundTransparency = 0.3
	Label.BackgroundColor3 = Color3.new(0, 0, 0)
	Label.TextColor3 = Color3.new(1, 1, 1)
	Label.TextSize = 11
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Text = "lua-apps-next\n60662da3382\n12-21 11:34 PST"
	Label.Parent = PreviewBuildStamp
	PreviewBuildStamp.Parent = game:GetService("CoreGui")
	task.delay(10, function()
		-- upvalues: PreviewBuildStamp (copy)
		PreviewBuildStamp:Destroy()
	end)
end)

if not Success then
	warn("[Preview] build stamp failed:", Result)
end
local CoreGui = game:GetService("CoreGui")
local v1 = nil
local List = {}
game:GetService("ScriptContext").Error:Connect(function(Message, Text: string)
	-- upvalues: List (copy), v1 (ref), CoreGui (copy)
	if #List >= 6 then return end
	table.insert(List, Message .. "\n" .. string.sub(Text, 1, 300))
	local Success, Result = pcall(function()
		-- upvalues: v1 (upval), CoreGui (upval), List (upval)
		if v1 == nil then
			local PreviewErrors = Instance.new("ScreenGui")
			PreviewErrors.Name = "PreviewErrors"
			PreviewErrors.DisplayOrder = 1000000
			PreviewErrors.IgnoreGuiInset = true
			local Label = Instance.new("TextLabel")
			Label.Size = UDim2.fromScale(1, 0.5)
			Label.BackgroundTransparency = 0.2
			Label.BackgroundColor3 = Color3.new(0, 0, 0)
			Label.TextColor3 = Color3.new(1, 0.4, 0.4)
			Label.TextSize = 14
			Label.TextWrapped = true
			Label.TextXAlignment = Enum.TextXAlignment.Left
			Label.TextYAlignment = Enum.TextYAlignment.Top
			Label.Font = Enum.Font.Code
			Label.Parent = PreviewErrors
			PreviewErrors.Parent = CoreGui
			v1 = Label
		end
		if v1 then
			v1.Text = "[Preview] script errors:\n" .. table.concat(List, "\n\n")
		end
	end)
	
	if not Success then
		warn("[Preview] error overlay failed:", Result)
	end
end)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Flag = false
local Success1, Result1 = pcall(function()
	-- upvalues: HttpService (copy), Flag (ref), Players (copy)
	HttpService:RequestInternal({
		Url = "https://users.roblox.com/v1/users/authenticated/app-launch-info",
		Method = "GET"
	}):Start(function(p1, p2)
		-- upvalues: Flag (upval), HttpService (upval), Players (upval)
		Flag = true
		
		if not p1 or p2.StatusCode ~= 200 then
			warn("[Preview] not signed in:", p1, p2 and p2.StatusCode)
			
			return
		end
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, p2.Body)
		
		if not Success then
			warn("[Preview] app-launch-info decode failed:", Result)
			
			return
		end
		local Premium = if Result.isPremium then Enum.MembershipType.Premium else Enum.MembershipType.None
		local Success1, Result1 = pcall(function()
			-- upvalues: Players (upval), Result (copy), Premium (copy)
			Players:SetLocalPlayerInfo(Result.id, Result.name, Result.displayName or "", Premium, Result.ageBracket == 1)
		end)
		
		if not Success1 then
			warn("[Preview] SetLocalPlayerInfo failed:", Result1)
		end
	end)
end)

if not Success1 then
	warn("[Preview] app-launch-info request failed:", Result1)
end
local ClockTime = os.clock()
while Success1 and (not Flag and os.clock() - ClockTime < 10) do
	task.wait(0.05)
end
task.wait()
local Success2, Result2 = pcall(function()
	game:GetService("AppUpdateService"):CheckForUpdate(function(p1)
		print("[Preview] CheckForUpdate:", p1)
	end)
end)

if not Success2 then
	warn("[Preview] CheckForUpdate failed:", Result2)
end
local Packages = game:GetService("CoreGui").RobloxGui.Modules.Packages
local Watch = require(Packages.ErrorRecovery.watchStartup)((require(Packages.RobloxAppHost.connectScriptErrors)))
local ReactModule = require(Packages.React)
local ReactRobloxModule = require(Packages.ReactRoblox)
local RobloxAppReactModule = require(Packages.RobloxApp.View.React.RobloxAppReact)
local RobloxApp = Instance.new("ScreenGui")
RobloxApp.Name = "RobloxApp"
require(Packages.Adaptivity.Display.configureRootGui)(RobloxApp)
RobloxApp.Parent = game:GetService("CoreGui")
ReactRobloxModule.createRoot(RobloxApp):render((ReactModule.createElement(RobloxAppReactModule, {
	watch = Watch,
	registry = require(Packages.Pages.PagesRoot),
	pageStrings = require(Packages.Pages.PagesStrings)
})))
Watch.markRootMounted()
task.defer(function()
	game:GetService("RunService").Heartbeat:Wait()
	local Success, Result = pcall(function()
		game:GetService("AppLifecycleObserverService"):TriggerOnLuaAppReadyToRender()
	end)
	
	if not Success then
		warn("[Preview] TriggerOnLuaAppReadyToRender failed:", Result)
	end
	local Success1, Result1 = pcall(function()
		game:GetService("GuiService"):BroadcastNotification("Home", 10)
	end)
	
	if not Success1 then
		warn("[Preview] APP_READY broadcast failed:", Result1)
	end
	local Success2, Result2 = pcall(function()
		local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
		local LocalPlayer = game:GetService("Players").LocalPlayer
		
		if LocalPlayer and LocalPlayer.UserId > 0 then
			AppLifecycleObserverService:TriggerOnLuaAppInteractive()
			
			return
		else
			AppLifecycleObserverService:TriggerOnLandingPageMount()
		end
	end)
	
	if not Success2 then
		warn("[Preview] interactive signal failed:", Result2)
	end
end)