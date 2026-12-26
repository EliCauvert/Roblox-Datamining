-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UtilityModule = require(CoreGui:FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell"):FindFirstChild("Utility"))
local Config = {
	BackgroundLoop = "RobloxMusic.ogg",
	Error = "Error.mp3",
	ButtonPress = "ButtonPress.mp3",
	MoveSelection = "MoveSelection.mp3",
	OverlayOpen = "OverlayOpen.mp3",
	PopUp = "PopUp.mp3",
	PurchaseSuccess = "PurchaseSuccess.mp3",
	ScreenChange = "ScreenChange.mp3",
	SideMenuSlideIn = "SideMenuSlideIn.mp3"
}
local T = {}

local function EaseOutCirc(p1, p2, Scale, p3)
	local A = p1 / p3 - 1
	
	return Scale * math.sqrt(1 - A * A) + p2
end

local function IsGameRunning()
	-- upvalues: RunService (copy)
	if UserSettings().GameSettings:InStudioMode() and game:GetService("UserInputService"):GetPlatform() ~= Enum.Platform.Windows then
		return RunService:IsRunning()
	else
		return true
	end
end

function GetSoundManager()
	-- upvalues: T (copy), Config (copy), IsGameRunning (copy), UtilityModule (copy), CoreGui (copy), GuiService (copy)
	local Volumes = {}
	
	local function FindSoundObjectForName(p1)
		-- upvalues: T (upval)
		if T[p1] then
			local Removed = table.remove(T[p1], 1)
			
			if Removed then
				table.insert(T[p1], Removed)
				
				return Removed
			end
		end
	end
	
	local Data = {
		SoundHolder = nil,
		CreateSound = function(_, Name)
			-- upvalues: Config (upval)
			local Text = "rbxasset://sounds/ui/Shell/" .. Config[Name]
			local Sound = Instance.new("Sound")
			Sound.Name = Name
			Sound.SoundId = Text
			
			return Sound
		end,
		Play = function(_, p1, p2, p3, p4, ...)
			-- upvalues: Config (upval), T (upval), Volumes (copy), IsGameRunning (upval)
			local v1 = nil
			
			if Config[p1] then
				local Flag = false
				local Sound = nil
				
				if T[p1] then
					local Removed = table.remove(T[p1], 1)
					
					if Removed then
						table.insert(T[p1], Removed)
						Sound = Removed
					else
						Flag = true
					end
				else
					Flag = true
				end
				if Flag then
					Sound = nil
				end
				if Sound then
					Sound.Volume = p2 or 1
					Sound.Looped = p3 or false
					Sound.Pitch = p4 or 1
					Sound:Play(...)
					Volumes[Sound] = Sound.Volume
					
					if not IsGameRunning() then
						Sound.Volume = 0
					end
					v1 = Sound
					
					return v1
				end
			else
				spawn(function()
					-- upvalues: p1 (copy)
					error("Unable to find sound: " .. tostring(p1))
				end)
			end
			return v1
		end
	}
	
	function Data:IsPlaying(ChildName)
		-- upvalues: Data (copy)
		local ChildName1 = Data.SoundHolder:FindFirstChild(ChildName)
		
		return if ChildName1 then ChildName1.IsPlaying else false
	end
	
	function Data:Stop(ChildName, ...)
		-- upvalues: Data (copy), Config (upval)
		if Data.SoundHolder and Config[ChildName] then
			local ChildName1 = Data.SoundHolder:FindFirstChild(ChildName)
			
			if ChildName1 then
				ChildName1:Stop()
			end
		end
	end
	
	function Data:TweenSound(Sound, p1, p2)
		-- upvalues: Volumes (copy), UtilityModule (upval), IsGameRunning (upval)
		Volumes[Sound] = nil
		UtilityModule.PropertyTweener(Sound, "Volume", Sound.Volume, p1, p2, function(...)
			-- upvalues: IsGameRunning (upval), UtilityModule (upval)
			return IsGameRunning() and UtilityModule.EaseInOutQuad(...) or 0
		end, true, function()
			-- upvalues: Volumes (upval), Sound (copy), p1 (copy)
			Volumes[Sound] = p1
		end)
	end
	
	local function Initialize()
		-- upvalues: CoreGui (upval), Data (copy), Config (upval), T (upval), GuiService (upval), IsGameRunning (upval), Volumes (copy)
		local AppShellSounds = Instance.new("Folder")
		AppShellSounds.Name = "AppShellSounds"
		AppShellSounds.Parent = CoreGui
		Data.SoundHolder = AppShellSounds
		
		for Name, _ in pairs(Config) do
			local Folder = Instance.new("Folder")
			Folder.Name = Name
			Folder.Parent = Data.SoundHolder
			T[Name] = {}
			local Sound = Data:CreateSound(Name)
			Sound.Parent = Folder
			table.insert(T[Name], Sound)
			local Sound1 = Data:CreateSound(Name)
			Sound1.Parent = Folder
			table.insert(T[Name], Sound1)
			local Sound2 = Data:CreateSound(Name)
			Sound2.Parent = Folder
			table.insert(T[Name], Sound2)
		end
		local v1 = nil
		GuiService:GetPropertyChangedSignal("SelectedCoreObject"):connect(function()
			-- upvalues: GuiService (upval), v1 (ref)
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if SelectedCoreObject and v1 then
				local MoveSelection = SelectedCoreObject:FindFirstChild("MoveSelection")
				
				if MoveSelection and MoveSelection:IsA("Sound") then
					MoveSelection.Volume = 0.35
					MoveSelection:Play()
				end
			end
			v1 = SelectedCoreObject
		end)
		
		if not IsGameRunning() then
			spawn(function()
				-- upvalues: IsGameRunning (upval), Volumes (upval)
				while not IsGameRunning() do
					wait(0.1)
				end
				for i, Volume in pairs(Volumes) do
					i.Volume = Volume
				end
			end)
		end
	end
	
	Initialize()
	
	return Data
end

return GetSoundManager()