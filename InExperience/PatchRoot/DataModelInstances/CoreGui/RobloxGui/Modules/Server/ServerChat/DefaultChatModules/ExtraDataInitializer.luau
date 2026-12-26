-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Config = {
	Groups = {
		{
			GroupId = 1200769,
			ChatColor = Color3.new(1, 0.8431372549019608, 0)
		}
	},
	Players = { {} }
}

local function MakeIsInGroup(GroupId, p1)
	assert(type(p1) == "nil" or type(p1) == "number", "requiredRank must be a number or nil")
	
	return function(Player: Player): boolean
		-- upvalues: p1 (copy), GroupId (copy)
		if not Player or not Player.UserId then
			return false
		end
		local _ = Player.UserId
		local IsInGroup = false
		local Success, Result = pcall(function()
			-- upvalues: p1 (upval), IsInGroup (ref), Player (copy), GroupId (upval)
			if p1 then
				IsInGroup = p1 < Player:GetRankInGroup(GroupId)
			else
				IsInGroup = Player:IsInGroup(GroupId)
			end
		end)
		
		if not Success and Result then
			print("Error checking in group: " .. Result)
		end
		return IsInGroup
	end
end

local function ConstructIsInGroups()
	-- upvalues: Config (copy)
	if Config.Groups then
		for _, Group in pairs(Config.Groups) do
			local GroupId = Group.GroupId
			local Rank = Group.Rank
			assert(type(Rank) == "nil" or type(Rank) == "number", "requiredRank must be a number or nil")
			
			function Group.IsInGroup(Player: Player): boolean
				-- upvalues: Rank (copy), GroupId (copy)
				if not Player or not Player.UserId then
					return false
				end
				local _ = Player.UserId
				local IsInGroup = false
				local Success, Result = pcall(function()
					-- upvalues: Rank (upval), IsInGroup (ref), Player (copy), GroupId (upval)
					if Rank then
						IsInGroup = Rank < Player:GetRankInGroup(GroupId)
					else
						IsInGroup = Player:IsInGroup(GroupId)
					end
				end)
				
				if not Success and Result then
					print("Error checking in group: " .. Result)
				end
				return IsInGroup
			end
		end
	end
end

ConstructIsInGroups()
local Players = game:GetService("Players")

local function GetSpecialChatColor(ChildName)
	-- upvalues: Config (copy), Players (copy)
	if Config.Players then
		local ChildName1 = Players:FindFirstChild(ChildName)
		
		if ChildName1 then
			for _, Player in pairs(Config.Players) do
				if ChildName1.UserId == Player.UserId then
					return Player.ChatColor
				end
			end
		end
	end
	if Config.Groups then
		for _, Group in pairs(Config.Groups) do
			if Group.IsInGroup(Players:FindFirstChild(ChildName)) then
				return Group.ChatColor
			end
		end
	end
end

return function(p1)
	-- upvalues: GetSpecialChatColor (copy), Players (copy)
	local List = {
		Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157),
		Color3.new(0.00392156862745098, 0.6352941176470588, 1),
		Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353),
		BrickColor.new("Bright violet").Color, BrickColor.new("Bright orange").Color,
		BrickColor.new("Bright yellow").Color,
		BrickColor.new("Light reddish violet").Color,
		BrickColor.new("Brick yellow").Color
	}
	
	local function GetNameValue(Text: string): number
		local Total = 0
		
		for i = 1, #Text do
			local ByteValue = string.byte((string.sub(Text, i, i)))
			local NewI = #Text - i + 1
			
			if #Text % 2 == 1 then
				NewI -= 1
			end
			if NewI % 4 >= 2 then
				ByteValue = -ByteValue
			end
			Total += ByteValue
		end
		return Total
	end
	
	local function ComputeNameColor(Name) --[[ Line: 110 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: List (copy), GetNameValue (copy)
		return List[(GetNameValue(Name) + 0) % #List + 1]
	end
	
	local function GetNameColor(Speaker) --[[ Line: 114 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: List (copy), GetNameValue (copy), ComputeNameColor (copy)
		local Player = Speaker:GetPlayer()
		
		return if Player and Player.Team ~= nil then Player.TeamColor.Color else ComputeNameColor(Speaker.Name)
	end
	
	local function onNewSpeaker(ChildName)
		-- upvalues: p1 (copy), List (copy), GetNameValue (copy), GetSpecialChatColor (upval), ComputeNameColor (copy), GetNameColor (copy)
		local Speaker = p1:GetSpeaker(ChildName)
		
		if not Speaker:GetExtraData("NameColor") then
			Speaker:SetExtraData("NameColor", GetNameColor(Speaker))
		end
		if not Speaker:GetExtraData("ChatColor") then
			local SpecialChatColor = GetSpecialChatColor(ChildName)
			
			if SpecialChatColor then
				Speaker:SetExtraData("ChatColor", SpecialChatColor)
			end
		end
		if not Speaker:GetExtraData("Tags") then
			Speaker:SetExtraData("Tags", {})
		end
	end
	
	p1.SpeakerAdded:connect(onNewSpeaker)
	
	for _, Value in pairs(p1:GetSpeakerList()) do
		onNewSpeaker(Value)
	end
	local ChangedConnections = {}
	Players.PlayerAdded:connect(function(Player)
		-- upvalues: p1 (copy), List (copy), GetNameValue (copy), ChangedConnections (copy), ComputeNameColor (copy), GetNameColor (copy)
		ChangedConnections[Player] = Player.Changed:connect(function(p2)
			-- upvalues: p1 (upval), Player (copy), List (upval), GetNameValue (upval), ComputeNameColor (upval), GetNameColor (upval)
			local Speaker = p1:GetSpeaker(Player.Name)
			
			if Speaker and (p2 == "TeamColor" or p2 == "Neutral" or p2 == "Team") then
				Speaker:SetExtraData("NameColor", GetNameColor(Speaker))
			end
		end)
	end)
	Players.PlayerRemoving:connect(function(Player)
		-- upvalues: ChangedConnections (copy)
		local ChangedConnection = ChangedConnections[Player]
		
		if ChangedConnection then
			ChangedConnection:Disconnect()
		end
		ChangedConnections[Player] = nil
	end)
end