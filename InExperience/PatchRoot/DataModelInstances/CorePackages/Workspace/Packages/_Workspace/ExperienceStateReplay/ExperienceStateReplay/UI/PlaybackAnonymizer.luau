-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.5ms ]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local T = {}
local v1 = nil

local function isNameCharacter(Text: string): boolean --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
	return string.match(Text, "[%w_]") ~= nil
end

local function findWholeName(Text: string, Text1: string, Init: number)
	-- upvalues: isNameCharacter (copy)
	if Text1 == "" then
		return nil, nil
	end
	local Lowered = string.lower(Text)
	local Lowered1 = string.lower(Text1)
	local StartIndex = nil
	local EndIndex = nil
	while true do
		StartIndex, EndIndex = string.find(Lowered, Lowered1, Init, true)
		if StartIndex == nil or EndIndex == nil then
			return nil, nil
		end
		local Segment: string = if StartIndex > 1 then string.sub(Text, StartIndex - 1, StartIndex - 1) else ""
		local Segment1: string = if EndIndex < #Text then string.sub(Text, EndIndex + 1, EndIndex + 1) else ""
		local IsSegmentMatch: boolean = Segment == "" or not isNameCharacter(Segment)
		local IsSegmentMatch1: boolean = Segment1 == "" or not isNameCharacter(Segment1)
		
		if IsSegmentMatch and IsSegmentMatch1 then
			return StartIndex, EndIndex
		end
		Init = StartIndex + 1
	end
end

return {
	resolveName = function(p1)
		-- upvalues: T (ref)
		return T[p1]
	end,
	failureReason = function()
		-- upvalues: v1 (ref)
		return v1
	end,
	start = function(p1)
		-- upvalues: Workspace (copy), Players (copy), CoreGui (copy), T (ref), v1 (ref), findWholeName (copy)
		local List = nil
		List = if p1 and p1.root then { p1.root } elseif p1 and p1.roots then p1.roots else { Workspace, Players, CoreGui }
		local Players1 = if p1 and p1.players then p1.players else Players:GetPlayers()
		local ConnectPlayerAdded = if p1 and p1.connectPlayerAdded then p1.connectPlayerAdded else function(Callback)
			-- upvalues: Players (upval)
			local PlayerAddedConnection = Players.PlayerAdded:Connect(Callback)
			
			return function()
				-- upvalues: PlayerAddedConnection (copy)
				PlayerAddedConnection:Disconnect()
			end
		end
		local T1 = {}
		local List1 = {}
		local Meta = setmetatable({}, { __mode = "k" })
		local T2 = {}
		local T3 = {}
		local T4 = {}
		local Meta1 = setmetatable({}, { __mode = "k" })
		local Connections = {}
		local Meta2 = setmetatable({}, { __mode = "k" })
		local List2 = {}
		local Count = 1
		local Flag = false
		local Flag1 = false
		T = T1
		v1 = nil
		
		for _, Player in Players1 do
			if type(Player.Name) == "string" and Player.Name ~= "" then
				T3[string.lower(Player.Name)] = true
			end
			if type(Player.DisplayName) == "string" and Player.DisplayName ~= "" then
				T3[string.lower(Player.DisplayName)] = true
			end
		end
		local function anonymizeText(Text: string): string
			-- upvalues: List1 (copy), findWholeName (upval), T1 (copy)
			local List = {}
			local StartIndex = 1
			while StartIndex <= #Text do
				local v2: number? = nil
				local v3: number? = nil
				local v4 = nil
				
				for _, Value in List1 do
					local WholeName, WholeName2 = findWholeName(Text, Value, StartIndex)
					
					if WholeName ~= nil and (v2 == nil or WholeName < v2) then
						v2 = WholeName
						v3 = WholeName2
						v4 = T1[Value]
					end
				end
				if v2 ~= nil and v3 ~= nil and v4 ~= nil then
					table.insert(List, (string.sub(Text, StartIndex, v2 - 1)))
					table.insert(List, v4)
					StartIndex = v3 + 1
					continue
				end
				table.insert(List, (string.sub(Text, StartIndex)))
				break
			end
			return table.concat(List)
		end
		
		local function anonymizeRichText(Text: string): string
			-- upvalues: anonymizeText (copy)
			local List = {}
			local Init = 1
			while Init <= #Text do
				local StartIndex, EndIndex = string.find(Text, "<[^<>]*>", Init)
				
				if StartIndex ~= nil and EndIndex ~= nil then
					table.insert(List, anonymizeText((string.sub(Text, Init, StartIndex - 1))))
					table.insert(List, (string.sub(Text, StartIndex, EndIndex)))
					Init = EndIndex + 1
					continue
				end
				table.insert(List, anonymizeText((string.sub(Text, Init))))
				break
			end
			return table.concat(List)
		end
		
		local function isRichText(Label, p2): boolean
			if p2 == "Text" then
				local Success, Result = pcall(function()
					-- upvalues: Label (copy)
					return Label.RichText
				end)
				
				return Success and Result == true
			else
				return false
			end
		end
		
		local function sanitizeProperty(Label, PropertyName)
			-- upvalues: Meta1 (copy), anonymizeRichText (copy), anonymizeText (copy), T (upval), T1 (copy), v1 (upval)
			local Entry = Meta1[Label]
			local Entry1 = Entry and Entry[PropertyName]
			
			if Entry1 == nil or Entry1.applying then return end
			local Success, Result = pcall(function()
				-- upvalues: Label (copy), PropertyName (copy)
				return Label[PropertyName]
			end)
			
			if not Success or type(Result) ~= "string" then return end
			local LastSource = Result
			
			if Result == Entry1.lastApplied and Entry1.lastSource ~= nil then
				LastSource = Entry1.lastSource
			else
				Entry1.lastSource = Result
			end
			local Replacement = Entry1.replacement
			
			if not Replacement then
				local Enabled = nil
				if PropertyName == "Text" then
					local Result1
					Enabled, Result1 = pcall(function()
						-- upvalues: Label (copy)
						return Label.RichText
					end)
					
					if Enabled then
						Enabled = Result1 == true
					end
				else
					Enabled = false
				end
				Replacement = if Enabled then anonymizeRichText(LastSource) else anonymizeText(LastSource)
			end
			if Replacement == Result then return end
			Entry1.applying = true
			Entry1.applying = false
			
			if pcall(function()
				-- upvalues: Label (copy), PropertyName (copy), Replacement (copy)
				Label[PropertyName] = Replacement
			end) then
				Entry1.lastApplied = Replacement
				
				return
			end
			if not Entry1.writeFailureWarned then
				Entry1.writeFailureWarned = true
				local Text = "write-failed property=" .. PropertyName .. " instanceType=" .. (if typeof(Label) == "Instance" then Label.ClassName else typeof(Label))
				warn("[PLAYBACKANON] " .. Text)
				
				if T == T1 then
					v1 = Text
				end
			end
		end
		
		local function trackConnection(Key, Ancestor) --[[ Line: 226 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: Connections (copy), Meta2 (copy)
			Connections[Key] = true
			
			if Ancestor ~= nil then
				local Entry = Meta2[Ancestor]
				
				if Entry == nil then
					Entry = {}
					Meta2[Ancestor] = Entry
				end
				Entry[Key] = true
			end
		end
		
		local function unwatchInstance(Key)
			-- upvalues: Meta1 (copy), Meta (copy), Meta2 (copy), Connections (copy)
			Meta1[Key] = nil
			Meta[Key] = nil
			local Entry = Meta2[Key]
			
			if Entry == nil then return end
			Meta2[Key] = nil
			
			for Connection in Entry do
				Connection:Disconnect()
				Connections[Connection] = nil
			end
		end
		
		local function ensureInstanceCleanup(Key)
			-- upvalues: Meta2 (copy), List (ref), Meta1 (copy), Meta (copy), Connections (copy), trackConnection (copy)
			if typeof(Key) ~= "Instance" or Meta2[Key] ~= nil then return end
			Meta2[Key] = {}
			local AncestryChangedConnection = Key.AncestryChanged:Connect(function()
				-- upvalues: List (upval), Key (copy), Meta1 (upval), Meta (upval), Meta2 (upval), Connections (upval)
				local Flag = false
				
				for _, Ancestor in List do
					if Key == Ancestor or Key:IsDescendantOf(Ancestor) then
						Flag = true
						break
					end
				end
				if not Flag then
					Meta1[Key] = nil
					Meta[Key] = nil
					local Entry = Meta2[Key]
					
					if Entry == nil then return end
					Meta2[Key] = nil
					
					for Connection in Entry do
						Connection:Disconnect()
						Connections[Connection] = nil
					end
				end
			end)
			trackConnection(AncestryChangedConnection, Key)
		end
		
		local v5 = nil
		
		local function watchProperty(Label, PropertyName, Callback: () -> (), Replacement)
			-- upvalues: Meta1 (copy), sanitizeProperty (copy), ensureInstanceCleanup (copy), Connections (copy), Meta2 (copy), trackConnection (copy)
			local Entry = Meta1[Label]
			
			if Entry == nil then
				Entry = {}
				Meta1[Label] = Entry
			end
			local Entry1 = Entry[PropertyName]
			
			if Entry1 == nil then
				Entry[PropertyName] = {
					applying = false,
					lastSource = nil,
					lastApplied = nil,
					writeFailureWarned = false,
					onChanged = Callback,
					replacement = Replacement
				}
				ensureInstanceCleanup(Label)
				local Success, Result = pcall(function()
					-- upvalues: Label (copy), PropertyName (copy)
					return Label:GetPropertyChangedSignal(PropertyName)
				end)
				
				if Success then
					local Connection = Result:Connect(function()
						-- upvalues: Meta1 (upval), Label (copy), PropertyName (copy), sanitizeProperty (upval)
						local Entry = Meta1[Label]
						local Entry1 = Entry and Entry[PropertyName]
						
						if Entry1 == nil or Entry1.onChanged == nil then
							sanitizeProperty(Label, PropertyName)
						else
							Entry1.onChanged()
						end
					end)
					trackConnection(Connection, Label)
				end
				if Callback == nil then
					sanitizeProperty(Label, PropertyName)
				else
					Callback()
				end
			else
				if Replacement ~= nil then
					Entry1.replacement = Replacement
				end
				if Callback ~= nil then
					Entry1.onChanged = Callback
					Callback()
					
					return
				end
				if Replacement ~= nil then
					sanitizeProperty(Label, PropertyName)
				end
			end
		end
		
		v5 = function()
			-- upvalues: Meta1 (copy), sanitizeProperty (copy)
			local List = {}
			
			for i, Value in pairs(Meta1) do
				for Property in pairs(Value) do
					table.insert(List, { instance = i, property = Property })
				end
			end
			for _, Value1 in List do
				sanitizeProperty(Value1.instance, Value1.property)
			end
		end
		
		local function scheduleSanitizeAll() --[[ Line: 351 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag (ref), Flag1 (ref), v5 (ref)
			if not Flag then
				Flag = true
				task.defer(function()
					-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
					if not Flag then return end
					Flag = false
					
					if not Flag1 then
						v5()
					end
				end)
			end
		end
		
		local function rememberName(Text: string, p2): boolean
			-- upvalues: T1 (copy), T4 (copy), List1 (copy)
			if type(Text) ~= "string" or Text == "" or Text == p2 or T1[Text] ~= nil then
				return false
			elseif T4[string.lower(Text)] then
				return false
			else
				T1[Text] = p2
				table.insert(List1, Text)
				table.sort(List1, function(A, B): boolean
					return #B < #A
				end)
				
				return true
			end
		end
		
		local function watchIdentityProperty(Label, PropertyName, Replacement)
			-- upvalues: Meta1 (copy), rememberName (copy), sanitizeProperty (copy), Flag (ref), Flag1 (ref), v5 (ref), watchProperty (copy)
			watchProperty(Label, PropertyName, function()
				-- upvalues: Meta1 (upval), Label (copy), PropertyName (copy), rememberName (upval), Replacement (copy), sanitizeProperty (upval), Flag (upval), Flag1 (upval), v5 (upval)
				local v6 = Meta1[Label]
				local v7 = v6 and v6[PropertyName]
				
				if v7 == nil or v7.applying then return end
				local Success, Result = pcall(function()
					-- upvalues: Label (upval), PropertyName (upval)
					return Label[PropertyName]
				end)
				local v8 = if Success and Result ~= v7.lastApplied then rememberName(Result, Replacement) else false
				sanitizeProperty(Label, PropertyName)
				
				if v8 then
					if Flag then return end
					Flag = true
					task.defer(function()
						-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
						if not Flag then return end
						Flag = false
						
						if not Flag1 then
							v5()
						end
					end)
				end
			end, Replacement)
		end
		
		local function watchVisibleInstance(Descendant)
			-- upvalues: watchProperty (copy)
			if Descendant:IsA("TextLabel") or Descendant:IsA("TextButton") or Descendant:IsA("TextBox") then
				watchProperty(Descendant, "Text")
				
				return
			end
			if Descendant:IsA("StringValue") then
				watchProperty(Descendant, "Value")
				
				return
			end
			if Descendant:IsA("Humanoid") then
				watchProperty(Descendant, "DisplayName")
				watchProperty(Descendant, "InternalDisplayName")
				local Parent = Descendant.Parent
				
				if Parent and Parent:IsA("Model") then
					watchProperty(Parent, "Name")
				end
			end
		end
		
		local function watchCharacterIdentity(Character, Replacement)
			-- upvalues: Meta1 (copy), rememberName (copy), sanitizeProperty (copy), Flag (ref), Flag1 (ref), v5 (ref), watchProperty (copy)
			local Str = "Name"
			watchProperty(Character, "Name", function()
				-- upvalues: Meta1 (upval), Character (copy), Str (copy), rememberName (upval), Replacement (copy), sanitizeProperty (upval), Flag (upval), Flag1 (upval), v5 (upval)
				local v6 = Meta1[Character]
				local v7 = v6 and v6[Str]
				
				if v7 == nil or v7.applying then return end
				local Success, Result = pcall(function()
					-- upvalues: Character (upval), Str (upval)
					return Character[Str]
				end)
				local v8 = if Success and Result ~= v7.lastApplied then rememberName(Result, Replacement) else false
				sanitizeProperty(Character, Str)
				
				if v8 then
					if Flag then return end
					Flag = true
					task.defer(function()
						-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
						if not Flag then return end
						Flag = false
						
						if not Flag1 then
							v5()
						end
					end)
				end
			end, Replacement)
			
			if typeof(Character) ~= "Instance" then return end
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")
			
			if Humanoid ~= nil then
				local Str1 = "DisplayName"
				watchProperty(Humanoid, "DisplayName", function()
					-- upvalues: Meta1 (upval), Humanoid (copy), Str1 (copy), rememberName (upval), Replacement (copy), sanitizeProperty (upval), Flag (upval), Flag1 (upval), v5 (upval)
					local v6 = Meta1[Humanoid]
					local v7 = v6 and v6[Str1]
					
					if v7 == nil or v7.applying then return end
					local Success, Result = pcall(function()
						-- upvalues: Humanoid (upval), Str1 (upval)
						return Humanoid[Str1]
					end)
					local v8 = if Success and Result ~= v7.lastApplied then rememberName(Result, Replacement) else false
					sanitizeProperty(Humanoid, Str1)
					
					if v8 then
						if Flag then return end
						Flag = true
						task.defer(function()
							-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
							if not Flag then return end
							Flag = false
							
							if not Flag1 then
								v5()
							end
						end)
					end
				end, Replacement)
				local Str2 = "InternalDisplayName"
				watchProperty(Humanoid, "InternalDisplayName", function()
					-- upvalues: Meta1 (upval), Humanoid (copy), Str2 (copy), rememberName (upval), Replacement (copy), sanitizeProperty (upval), Flag (upval), Flag1 (upval), v5 (upval)
					local v6 = Meta1[Humanoid]
					local v7 = v6 and v6[Str2]
					
					if v7 == nil or v7.applying then return end
					local Success, Result = pcall(function()
						-- upvalues: Humanoid (upval), Str2 (upval)
						return Humanoid[Str2]
					end)
					local v8 = if Success and Result ~= v7.lastApplied then rememberName(Result, Replacement) else false
					sanitizeProperty(Humanoid, Str2)
					
					if v8 then
						if Flag then return end
						Flag = true
						task.defer(function()
							-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
							if not Flag then return end
							Flag = false
							
							if not Flag1 then
								v5()
							end
						end)
					end
				end, Replacement)
			end
		end
		
		local function watchPlayer(Player: Player)
			-- upvalues: Meta (copy), T3 (copy), T2 (copy), Count (ref), T4 (copy), rememberName (copy), Meta1 (copy), sanitizeProperty (copy), Flag (ref), Flag1 (ref), v5 (ref), watchProperty (copy), watchCharacterIdentity (copy), Connections (copy), Meta2 (copy), trackConnection (copy), scheduleSanitizeAll (copy)
			if Meta[Player] ~= nil then return end
			local Number: number? = tonumber(Player.UserId)
			
			if type(Player.Name) == "string" and Player.Name ~= "" then
				T3[string.lower(Player.Name)] = true
			end
			if type(Player.DisplayName) == "string" and Player.DisplayName ~= "" then
				T3[string.lower(Player.DisplayName)] = true
			end
			local Entry = if Number == nil or not (Number > 0) then nil else T2[Number]
			local Text = nil
			
			if Entry == nil then
				repeat
					Text = "Player" .. tostring(Count)
					Count += 1
				until not T3[string.lower(Text)]
				if Number ~= nil and Number > 0 then
					T2[Number] = Text
				end
			else
				Text = Entry
			end
			Meta[Player] = Text
			T4[string.lower(Text)] = true
			rememberName(Player.Name, Text)
			rememberName(Player.DisplayName, Text)
			local Replacement: string = Text
			local Str = "Name"
			watchProperty(Player, "Name", function()
				-- upvalues: Meta1 (upval), Player (copy), Str (copy), rememberName (upval), Replacement (copy), sanitizeProperty (upval), Flag (upval), Flag1 (upval), v5 (upval)
				local v6 = Meta1[Player]
				local v7 = v6 and v6[Str]
				
				if v7 == nil or v7.applying then return end
				local Success, Result = pcall(function()
					-- upvalues: Player (upval), Str (upval)
					return Player[Str]
				end)
				local v8 = if Success and Result ~= v7.lastApplied then rememberName(Result, Replacement) else false
				sanitizeProperty(Player, Str)
				
				if v8 then
					if Flag then return end
					Flag = true
					task.defer(function()
						-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
						if not Flag then return end
						Flag = false
						
						if not Flag1 then
							v5()
						end
					end)
				end
			end, Replacement)
			local Replacement1: string = Text
			local Str1 = "DisplayName"
			watchProperty(Player, "DisplayName", function()
				-- upvalues: Meta1 (upval), Player (copy), Str1 (copy), rememberName (upval), Replacement1 (copy), sanitizeProperty (upval), Flag (upval), Flag1 (upval), v5 (upval)
				local v6 = Meta1[Player]
				local v7 = v6 and v6[Str1]
				
				if v7 == nil or v7.applying then return end
				local Success, Result = pcall(function()
					-- upvalues: Player (upval), Str1 (upval)
					return Player[Str1]
				end)
				local v8 = if Success and Result ~= v7.lastApplied then rememberName(Result, Replacement1) else false
				sanitizeProperty(Player, Str1)
				
				if v8 then
					if Flag then return end
					Flag = true
					task.defer(function()
						-- upvalues: Flag (upval), Flag1 (upval), v5 (upval)
						if not Flag then return end
						Flag = false
						
						if not Flag1 then
							v5()
						end
					end)
				end
			end, Replacement1)
			local Character = Player.Character
			
			if Character then
				watchCharacterIdentity(Character, Text)
			end
			local Success, Result = pcall(function()
				-- upvalues: Player (copy)
				return Player.CharacterAdded
			end)
			
			if Success and Result then
				local Connection = Result:Connect(function(p2)
					-- upvalues: watchCharacterIdentity (upval), Text (ref)
					watchCharacterIdentity(p2, Text)
				end)
				trackConnection(Connection, Player)
			end
			scheduleSanitizeAll()
		end
		
		table.sort(Players1, function(A, B): boolean
			local Number: number = tonumber(A.UserId) or 0
			local Number1: number = tonumber(B.UserId) or 0
			
			return if Number == Number1 then tostring(A.Name) < tostring(B.Name) else Number < Number1
		end)
		
		for _, Value in Players1 do
			watchPlayer(Value)
		end
		for _, Value1 in List do
			for _, Descendant in Value1:GetDescendants() do
				watchVisibleInstance(Descendant)
			end
			local DescendantAddedConnection, DescendantAddedConnection2 = Value1.DescendantAdded:Connect(watchVisibleInstance)
			trackConnection(DescendantAddedConnection, DescendantAddedConnection2)
		end
		table.insert(List2, ConnectPlayerAdded(watchPlayer))
		v5()
		Flag = false
		print("[PLAYBACKANON] enabled source=lua")
		
		return function()
			-- upvalues: Flag1 (ref), Flag (ref), Connections (copy), List2 (copy), T (upval), T1 (copy), v1 (upval)
			Flag1 = true
			Flag = false
			
			for Connection in Connections do
				Connection:Disconnect()
			end
			for _, Value in List2 do
				Value()
			end
			if T == T1 then
				T = {}
				v1 = nil
			end
		end
	end
}