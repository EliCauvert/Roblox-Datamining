-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.5ms ]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end
local Module = {
	Value = false,
	ChangedEvent = Instance.new("BindableEvent")
}

local function getAnimateScript(Ancestor) --[[ Line: 15 | Recovered 22 calls inlined by the compiler ]]
	if Ancestor then
		local Animate = Ancestor:FindFirstChild("Animate")
		
		return if Animate and Animate:IsA("LocalScript") then Animate elseif Animate and Animate:IsA("Script") and Animate.RunContext == Enum.RunContext.Client then Animate else nil
	else
		return nil
	end
end

local function getPlayEmoteBindable(Ancestor) --[[ Line: 31 | Recovered 18 calls inlined by the compiler ]]
	-- upvalues: getAnimateScript (copy)
	local AnimateScript = getAnimateScript(Ancestor)
	if AnimateScript then
		local PlayEmote = AnimateScript:FindFirstChild("PlayEmote")
		
		return if PlayEmote and PlayEmote:IsA("BindableFunction") then PlayEmote else nil
	else
		return nil
	end
end

local function getCanPlayEmotes(p1): boolean --[[ Line: 45 | Recovered 13 calls inlined by the compiler ]]
	-- upvalues: getAnimateScript (copy), getPlayEmoteBindable (copy)
	local PlayEmoteBindable = getPlayEmoteBindable(p1)
	return PlayEmoteBindable ~= nil
end

local ChildAddedConnection = nil
local ChildAddedConnection1 = nil
local AncestryChangedConnection = nil

local function disconnectListeners() --[[ Line: 52 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: ChildAddedConnection (ref), ChildAddedConnection1 (ref), AncestryChangedConnection (ref)
	if ChildAddedConnection then
		ChildAddedConnection:Disconnect()
		ChildAddedConnection = nil
	end
	if ChildAddedConnection1 then
		ChildAddedConnection1:Disconnect()
		ChildAddedConnection1 = nil
	end
	if AncestryChangedConnection then
		AncestryChangedConnection:Disconnect()
		AncestryChangedConnection = nil
	end
end

local Callback = nil

local function checkUpdate(Ancestor) --[[ Line: 71 | Recovered 12 calls inlined by the compiler ]]
	-- upvalues: Module (copy), Callback (ref), getAnimateScript (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy)
	local CanPlayEmotes: boolean = getCanPlayEmotes(Ancestor)
	
	if Module.Value ~= CanPlayEmotes then
		Module.Value = CanPlayEmotes
		Module.ChangedEvent:Fire(CanPlayEmotes)
	end
	Callback(CanPlayEmotes, Ancestor)
end

local function connectAnimateAddedListener(p1)
	-- upvalues: Module (copy), Callback (ref), ChildAddedConnection (ref), getAnimateScript (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy), checkUpdate (copy)
	local AnimateScript = getAnimateScript(p1)
	if not AnimateScript then
		ChildAddedConnection = p1.ChildAdded:Connect(function(Child)
			-- upvalues: p1 (copy), Module (upval), Callback (upval), getAnimateScript (upval), getPlayEmoteBindable (upval), getCanPlayEmotes (upval), checkUpdate (upval)
			if (Child:IsA("LocalScript") or Child:IsA("Script") and Child.RunContext == Enum.RunContext.Client) and Child.Name == "Animate" then
				checkUpdate(p1)
			end
		end)
		
		return
	end
	checkUpdate(p1)
end

local function connectPlayEmoteAddedListener(p1, p2)
	-- upvalues: Module (copy), Callback (ref), ChildAddedConnection1 (ref), getAnimateScript (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy), checkUpdate (copy)
	local PlayEmoteBindable = getPlayEmoteBindable(p1)
	if not PlayEmoteBindable then
		ChildAddedConnection1 = p2.ChildAdded:Connect(function(Child)
			-- upvalues: p1 (copy), Module (upval), Callback (upval), getAnimateScript (upval), getPlayEmoteBindable (upval), getCanPlayEmotes (upval), checkUpdate (upval)
			if Child:IsA("BindableFunction") and Child.Name == "PlayEmote" then
				checkUpdate(p1)
			end
		end)
		
		return
	end
	checkUpdate(p1)
end

local function connectPlayEmoteRemovedListener(p1)
	-- upvalues: Module (copy), Callback (ref), AncestryChangedConnection (ref), getAnimateScript (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy), checkUpdate (copy)
	local PlayEmoteBindable = getPlayEmoteBindable(p1)
	if PlayEmoteBindable then
		AncestryChangedConnection = PlayEmoteBindable.AncestryChanged:Connect(function(_, NewParent)
			-- upvalues: PlayEmoteBindable (copy), p1 (copy), Module (upval), Callback (upval), getAnimateScript (upval), getPlayEmoteBindable (upval), getCanPlayEmotes (upval), checkUpdate (upval)
			if not NewParent or not PlayEmoteBindable:IsDescendantOf(p1) then
				checkUpdate(p1)
			end
		end)
		
		return
	end
	checkUpdate(p1)
end

Callback = function(p1, Ancestor)
	-- upvalues: ChildAddedConnection (ref), ChildAddedConnection1 (ref), AncestryChangedConnection (ref), Module (copy), Callback (ref), getAnimateScript (copy), disconnectListeners (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy), checkUpdate (copy)
	disconnectListeners()
	if not Ancestor then return end
	if p1 then
		local PlayEmoteBindable = getPlayEmoteBindable(Ancestor)
		if PlayEmoteBindable then
			AncestryChangedConnection = PlayEmoteBindable.AncestryChanged:Connect(function(_, NewParent)
				-- upvalues: PlayEmoteBindable (copy), Ancestor (copy), Module (upval), Callback (upval)
				if not NewParent or not PlayEmoteBindable:IsDescendantOf(Ancestor) then
					checkUpdate(Ancestor)
				end
			end)
			
			return
		end
		checkUpdate(Ancestor)
	else
		local AnimateScript = getAnimateScript(Ancestor)
		if AnimateScript then
			local PlayEmoteBindable1 = getPlayEmoteBindable(Ancestor)
			if not PlayEmoteBindable1 then
				ChildAddedConnection1 = AnimateScript.ChildAdded:Connect(function(Child)
					-- upvalues: Ancestor (copy), Module (upval), Callback (upval)
					if Child:IsA("BindableFunction") and Child.Name == "PlayEmote" then
						checkUpdate(Ancestor)
					end
				end)
				
				return
			end
			checkUpdate(Ancestor)
		else
			local AnimateScript1 = getAnimateScript(Ancestor)
			if not AnimateScript1 then
				ChildAddedConnection = Ancestor.ChildAdded:Connect(function(Child)
					-- upvalues: Ancestor (copy), Module (upval), Callback (upval)
					if (Child:IsA("LocalScript") or Child:IsA("Script") and Child.RunContext == Enum.RunContext.Client) and Child.Name == "Animate" then
						checkUpdate(Ancestor)
					end
				end)
				
				return
			end
			checkUpdate(Ancestor)
		end
	end
end

local function onCharacterChanged(p1)
	-- upvalues: ChildAddedConnection (ref), ChildAddedConnection1 (ref), AncestryChangedConnection (ref), Module (copy), Callback (ref), getAnimateScript (copy), disconnectListeners (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy), checkUpdate (copy)
	disconnectListeners()
	checkUpdate(p1)
end

LocalPlayer:GetPropertyChangedSignal("Character"):Connect(function()
	-- upvalues: LocalPlayer (ref), ChildAddedConnection (ref), ChildAddedConnection1 (ref), AncestryChangedConnection (ref), Module (copy), Callback (ref), getAnimateScript (copy), disconnectListeners (copy), getPlayEmoteBindable (copy), getCanPlayEmotes (copy), checkUpdate (copy)
	local Character = LocalPlayer.Character
	disconnectListeners()
	checkUpdate(Character)
end)
local Character = LocalPlayer.Character
disconnectListeners()
checkUpdate(Character)
return Module