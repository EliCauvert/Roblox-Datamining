-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local _Color3 = Color3.new(0.10588235294117647, 0.9882352941176471, 0.4196078431372549)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local IsTenFootInterface = require(CorePackages.Workspace.Packages.AppCommonLib).isTenFootInterface()
local function CreateModule()
	-- upvalues: CreateFunction (copy), RobloxGui (copy), _Color3 (copy), Players (copy)
	local Config = { Container = nil }
	local T = {}
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	
	local function createContainer()
		-- upvalues: Config (copy), CreateFunction (upval), RobloxGui (upval)
		if not Config.Container then
			Config.Container = CreateFunction("ImageButton")({
				Name = "TopRightContainer",
				AutoButtonColor = false,
				Image = "",
				Active = false,
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 350, 0, 100),
				Position = UDim2.new(1, -415, 0, 10),
				Parent = RobloxGui
			})
		end
	end
	
	function removeFromDisplayStack(Frame)
		-- upvalues: T (copy), BindableEvent (copy)
		local v1: number? = nil
		
		for i = 1, #T do
			if T[i] ~= Frame then
				continue
			end
			v1 = i + 1
			break
		end
		local Frame1 = Frame
		
		for i1 = v1, #T do
			local Entry = T[i1]
			Entry.Position = UDim2.new(Entry.Position.X.Scale, Entry.Position.X.Offset, Entry.Position.Y.Scale, Frame1.AbsolutePosition.Y)
			Frame1 = Entry
		end
		BindableEvent:Fire()
	end
	
	function addBackToDisplayStack(Frame)
		-- upvalues: T (copy), BindableEvent (copy)
		local A = 0
		
		for i = 1, #T do
			if T[i] ~= Frame then
				continue
			end
			A = i + 1
			break
		end
		local Frame1 = Frame
		
		for i1 = A, #T do
			local Entry = T[i1]
			Entry.Position = UDim2.new(Entry.Position.X.Scale, Entry.Position.X.Offset, Entry.Position.Y.Scale, Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y + 4)
			Frame1 = Entry
		end
		BindableEvent:Fire()
	end
	
	function addToDisplayStack(p1)
		-- upvalues: T (copy), createContainer (copy), Config (copy), BindableEvent (copy)
		local Entry = if #T > 0 then T[#T] else nil
		T[#T + 1] = p1
		p1.Position = UDim2.new(p1.Position.X.Scale, p1.Position.X.Offset, p1.Position.Y.Scale, if Entry then Entry.AbsolutePosition.Y + Entry.AbsoluteSize.Y + 4 else 0)
		createContainer()
		p1.Parent = Config.Container
		p1.Changed:connect(function(p2)
			-- upvalues: p1 (copy)
			if p2 == "Visible" then
				if not p1.Visible then
					removeFromDisplayStack(p1)
					
					return
				end
				addBackToDisplayStack(p1)
			end
		end)
		BindableEvent:Fire()
	end
	
	function Config:CreateHealthBar()
		-- upvalues: Config (copy), CreateFunction (upval), _Color3 (upval), createContainer (copy), BindableEvent1 (copy)
		Config.HealthContainer = CreateFunction("Frame")({
			Name = "HealthContainer",
			BorderSizePixel = 0,
			BackgroundTransparency = 0.5,
			Size = UDim2.new(1, -86, 0, 50),
			Position = UDim2.new(0, 92, 0, 0),
			BackgroundColor3 = Color3.new(0, 0, 0)
		})
		local v2 = CreateFunction("Frame")({
			Name = "HealthFill",
			BorderSizePixel = 0,
			BackgroundTransparency = 0,
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 0, 0),
			BackgroundColor3 = _Color3,
			Parent = CreateFunction("Frame")({
				Name = "HealthFillHolder",
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -10, 1, -10),
				Position = UDim2.new(0, 5, 0, 5),
				BackgroundColor3 = Color3.new(1, 1, 1),
				Parent = Config.HealthContainer
			})
		})
		local _ = CreateFunction("TextLabel")({
			Name = "HealthText",
			BackgroundTransparency = 0.5,
			Text = "Health",
			BorderSizePixel = 0,
			Size = UDim2.new(0, 98, 0, 50),
			Position = UDim2.new(0, -100, 0, 0),
			BackgroundColor3 = Color3.new(0, 0, 0),
			Font = Enum.Font.SourceSans,
			FontSize = Enum.FontSize.Size36,
			TextColor3 = Color3.new(1, 1, 1),
			Parent = Config.HealthContainer
		})
		local v3 = CreateFunction("TextLabel")({ Visible = false })
		local v4 = CreateFunction("TextLabel")({ Visible = false })
		addToDisplayStack(Config.HealthContainer)
		createContainer()
		Config.HealthContainer.Changed:connect(function()
			-- upvalues: BindableEvent1 (upval)
			BindableEvent1:Fire()
		end)
		
		return Config.Container, v3, Config.HealthContainer, v2, v4
	end
	
	function Config:CreateAccountType(Text)
		-- upvalues: Config (copy), CreateFunction (upval), RobloxGui (upval)
		Config.AccountTypeContainer = CreateFunction("Frame")({
			Name = "AccountTypeContainer",
			BorderSizePixel = 0,
			BackgroundTransparency = 0.5,
			Size = UDim2.new(0, 50, 0, 50),
			Position = UDim2.new(1, -55, 0, 10),
			BackgroundColor3 = Color3.new(0, 0, 0),
			Parent = RobloxGui
		})
		local _ = CreateFunction("TextLabel")({
			Name = "AccountTypeText",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 0, 0),
			BackgroundColor3 = Color3.new(0, 0, 0),
			Font = Enum.Font.SourceSans,
			FontSize = Enum.FontSize.Size36,
			Text = Text,
			TextColor3 = Color3.new(1, 1, 1),
			Parent = Config.AccountTypeContainer,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center
		})
	end
	
	function Config:SetupTopStat()
		-- upvalues: CreateFunction (upval), Players (upval)
		local TopStatEnabled = true
		local DisplayedStat = nil
		local ChangedConnection = nil
		local AncestryChangedConnection = nil
		local ChildAddedConnection = nil
		local Parent = nil
		
		local function makeTenFootInterfaceStat()
			-- upvalues: Parent (ref), CreateFunction (upval)
			if not Parent then
				Parent = CreateFunction("Frame")({
					Name = "OneStatFrame",
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 36),
					Position = UDim2.new(0, 0, 0, 0)
				})
				local StatValue = CreateFunction("TextLabel")({
					Name = "StatName",
					BackgroundTransparency = 1,
					TextStrokeTransparency = 0,
					Text = " StatName:",
					BorderSizePixel = 0,
					ClipsDescendants = true,
					Size = UDim2.new(0.5, 0, 0, 36),
					Font = Enum.Font.SourceSans,
					FontSize = Enum.FontSize.Size36,
					TextStrokeColor3 = Color3.new(0.40784313725490196, 0.40784313725490196, 0.40784313725490196),
					TextColor3 = Color3.new(1, 1, 1),
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = Parent
				}):clone()
				StatValue.Position = UDim2.new(0.5, 0, 0, 0)
				StatValue.Name = "StatValue"
				StatValue.Text = "123,643,231"
				StatValue.TextXAlignment = Enum.TextXAlignment.Right
				StatValue.Parent = Parent
				addToDisplayStack(Parent)
			end
		end
		
		local Callback = nil
		
		local function setDisplayedStat(Value)
			-- upvalues: ChangedConnection (ref), AncestryChangedConnection (ref), DisplayedStat (ref), makeTenFootInterfaceStat (copy), Callback (ref)
			if ChangedConnection then
				ChangedConnection:disconnect()
				ChangedConnection = nil
			end
			if AncestryChangedConnection then
				AncestryChangedConnection:disconnect()
				AncestryChangedConnection = nil
			end
			DisplayedStat = Value
			
			if DisplayedStat then
				makeTenFootInterfaceStat()
				Callback(DisplayedStat)
				AncestryChangedConnection = DisplayedStat.AncestryChanged:connect(function()
					-- upvalues: Callback (upval), DisplayedStat (upval)
					Callback(DisplayedStat, "Parent")
				end)
				ChangedConnection = DisplayedStat.Changed:connect(function(p1)
					-- upvalues: Callback (upval), DisplayedStat (upval)
					Callback(DisplayedStat, p1)
				end)
			end
		end
		
		Callback = function(DisplayedStat, p1)
			-- upvalues: Parent (ref), setDisplayedStat (copy), TopStatEnabled (ref)
			if p1 and p1 == "Parent" then
				Parent.StatName.Text = ""
				Parent.StatValue.Text = ""
				setDisplayedStat(nil)
				tenFootInterfaceChanged()
				
				return
			end
			if TopStatEnabled then
				Parent.StatName.Text = " " .. tostring(DisplayedStat.Name) .. ":"
				Parent.StatValue.Text = tostring(DisplayedStat.Value)
			else
				Parent.StatName.Text = ""
				Parent.StatValue.Text = ""
			end
		end
		
		local function isValidStat(Object)
			return Object:IsA("StringValue") or (Object:IsA("IntValue") or (Object:IsA("BoolValue") or (Object:IsA("NumberValue") or (Object:IsA("DoubleConstrainedValue") or Object:IsA("IntConstrainedValue")))))
		end
		
		local function tenFootInterfaceNewStat(p1) --[[ Line: 304 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: DisplayedStat (ref), isValidStat (copy), setDisplayedStat (copy)
			if not DisplayedStat and isValidStat(p1) then
				setDisplayedStat(p1)
			end
		end
		
		local LocalPlayer = Players.LocalPlayer
		while not LocalPlayer do
			Players.PlayerAdded:wait()
			LocalPlayer = Players.LocalPlayer
		end
		function tenFootInterfaceChanged()
			-- upvalues: LocalPlayer (ref), DisplayedStat (ref), isValidStat (copy), setDisplayedStat (copy), ChildAddedConnection (ref), tenFootInterfaceNewStat (copy)
			local Leaderstats = LocalPlayer:FindFirstChild("leaderstats")
			
			if Leaderstats then
				local Children = Leaderstats:GetChildren()
				
				for i = 1, #Children do
					local Child = Children[i]
					
					if not DisplayedStat and isValidStat(Child) then
						setDisplayedStat(Child)
					end
				end
				if ChildAddedConnection then
					ChildAddedConnection:disconnect()
				end
				ChildAddedConnection = Leaderstats.ChildAdded:connect(function(Child)
					-- upvalues: DisplayedStat (upval), isValidStat (upval), setDisplayedStat (upval), tenFootInterfaceNewStat (upval)
					tenFootInterfaceNewStat(Child)
				end)
			end
		end
		
		if LocalPlayer:FindFirstChild("leaderstats") then
			tenFootInterfaceChanged()
		else
			LocalPlayer.ChildAdded:connect(tenFootInterfaceChanged)
		end
		return {
			SetTopStatEnabled = function(_, Value)
				-- upvalues: TopStatEnabled (ref), DisplayedStat (ref), Callback (ref)
				TopStatEnabled = Value
				
				if DisplayedStat then
					Callback(DisplayedStat, "")
				end
			end
		}
	end
	
	return Config
end

local v2 = CreateModule()

return {
	IsEnabled = function(_)
		-- upvalues: IsTenFootInterface (copy)
		return IsTenFootInterface
	end,
	CreateHealthBar = function(_)
		-- upvalues: v2 (copy)
		return v2:CreateHealthBar()
	end,
	CreateAccountType = function(_, p1)
		-- upvalues: v2 (copy)
		return v2:CreateAccountType(p1)
	end,
	SetupTopStat = function(_)
		-- upvalues: v2 (copy)
		return v2:SetupTopStat()
	end
}