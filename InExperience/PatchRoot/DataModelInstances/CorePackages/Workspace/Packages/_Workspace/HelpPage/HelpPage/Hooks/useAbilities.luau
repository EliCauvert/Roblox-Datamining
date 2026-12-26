-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.8ms ]]

local Players = game:GetService("Players")
local StarterPlayer = game:GetService("StarterPlayer")
local UserPlayerScriptsCCLIntegrationDEngineFeature = game:GetEngineFeature("UserPlayerScriptsCCLIntegrationD")
local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local BindingConfigsModule = require(Parent.Configs.BindingConfigs)
local _ = require(Parent.Configs.ConfigTypes)
local ConstantsModule = require(Parent.Constants)
local function getStaticCharacterMovementControlCount(): number
	-- upvalues: BindingConfigsModule (copy)
	local Count = 0
	
	for _, Control in BindingConfigsModule.Controls do
		if Control.keyboardInput ~= nil and Control.keyboardInput.group.id == BindingConfigsModule.ControlGroups.CharacterMovement.id then
			Count += 1
		end
	end
	return Count
end

local v1 = getStaticCharacterMovementControlCount()

local function getAbilityLayoutOrder(Text: string) --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (copy)
	if string.match(Text, "^AbilityAction%d+$") == nil then
		return nil
	else
		local Number: number? = tonumber((string.sub(Text, 14)))
		
		return if Number == nil then nil else v1 + Number
	end
end

local function getCharacterContext(p1)
	-- upvalues: UserPlayerScriptsCCLIntegrationDEngineFeature (copy), StarterPlayer (copy)
	local PlayerModule = if UserPlayerScriptsCCLIntegrationDEngineFeature then StarterPlayer:FindFirstChild("PlayerModule") else p1
	
	if PlayerModule == nil then
		return nil
	end
	local InputContexts = PlayerModule:FindFirstChild("InputContexts")
	
	if InputContexts == nil then
		return nil
	else
		local CharacterContext = InputContexts:FindFirstChild("CharacterContext")
		
		return if CharacterContext == nil or not CharacterContext:IsA("InputContext") then nil else CharacterContext
	end
end

local function getKeyboardCombo(Input)
	local List = {}
	local PrimaryModifier = Input.PrimaryModifier
	local SecondaryModifier = Input.SecondaryModifier
	local KeyCode = Input.KeyCode
	
	if PrimaryModifier ~= Enum.KeyCode.None then
		table.insert(List, PrimaryModifier)
	end
	if SecondaryModifier ~= Enum.KeyCode.None then
		table.insert(List, SecondaryModifier)
	end
	if KeyCode ~= Enum.KeyCode.None then
		table.insert(List, KeyCode)
	end
	return if #List == 0 then nil else List
end

local function getAssetAttribute(Player, AttributeName) --[[ Line: 95 | Recovered 1 call inlined by the compiler ]]
	local Attribute = Player:GetAttribute(AttributeName)
	
	return if type(Attribute) == "string" and Attribute ~= "" then Attribute else nil
end

local function readAction(Player)
	-- upvalues: v1 (copy), ConstantsModule (copy), getKeyboardCombo (copy), BindingConfigsModule (copy), getAbilityLayoutOrder (copy), getAssetAttribute (copy)
	local Name: string = Player.Name
	local AbilityLayoutOrder = getAbilityLayoutOrder(Name)
	if AbilityLayoutOrder == nil then
		return nil
	end
	local Input = {}
	local Input1 = {}
	
	for _, InputBinding in Player:GetChildren() do
		if InputBinding:IsA("InputBinding") then
			local KeyCode = InputBinding.KeyCode
			
			if KeyCode ~= nil then
				if ConstantsModule.HELP_PAGE.GAMEPAD_LAYOUT_ORDER[KeyCode] == nil then
					local KeyboardCombo = getKeyboardCombo(InputBinding)
					
					if KeyboardCombo ~= nil then
						table.insert(Input, KeyboardCombo)
					end
				else
					table.insert(Input1, KeyCode)
				end
			end
		end
	end
	local Data = {
		label = Player.DisplayName,
		disabled = not Player.Enabled,
		actionAssetId = getAssetAttribute(Player, "ButtonPressedAssetId")
	}
	
	if #Input > 0 then
		Data.keyboardInput = {
			input = Input,
			group = BindingConfigsModule.ControlGroups.CharacterMovement,
			layoutOrder = AbilityLayoutOrder
		}
	end
	if #Input1 > 0 then
		Data.gamepadInput = { input = Input1 }
	end
	return Data
end

local function readAbilities(p1)
	-- upvalues: getCharacterContext (copy), readAction (copy)
	local CharacterContext = getCharacterContext(p1)
	
	if CharacterContext == nil or not CharacterContext.Enabled then
		return nil
	end
	local T = {}
	
	for _, InputAction in CharacterContext:GetChildren() do
		if InputAction:IsA("InputAction") then
			local Action = readAction(InputAction)
			
			if Action ~= nil then
				T[InputAction.Name] = Action
			end
		end
	end
	return T
end

local function disconnectAll(Tbl) --[[ Line: 176 | Recovered 10 calls inlined by the compiler ]]
	for _, Connection in Tbl do
		Connection:Disconnect()
	end
	table.clear(Tbl)
end

return function(p2)
	-- upvalues: Players (copy), ReactModule (copy), readAbilities (copy), UserPlayerScriptsCCLIntegrationDEngineFeature (copy), getCharacterContext (copy), StarterPlayer (copy), disconnectAll (copy)
	local p3 = p2 or Players.LocalPlayer
	local UseStateResult, UseStateResult2 = ReactModule.useState((readAbilities(p3)))
	ReactModule.useEffect(function()
		-- upvalues: UserPlayerScriptsCCLIntegrationDEngineFeature (upval), p3 (copy), UseStateResult2 (copy), readAbilities (upval), getCharacterContext (upval), StarterPlayer (upval), disconnectAll (upval)
		if not UserPlayerScriptsCCLIntegrationDEngineFeature and p3 == nil then return end
		local List = {}
		local List1 = {}
		local List2 = {}
		local List3 = {}
		local List4 = {}
		
		local function refresh() --[[ Line: 198 | Recovered 13 calls inlined by the compiler ]]
			-- upvalues: UseStateResult2 (upval), readAbilities (upval), p3 (upval)
			UseStateResult2((readAbilities(p3)))
		end
		
		local v2 = nil
		local _ = nil
		local _ = nil
		
		local function v48()
			-- upvalues: List4 (copy), getCharacterContext (upval), p3 (upval), refresh (copy), v48 (ref), UseStateResult2 (upval), readAbilities (upval), disconnectAll (upval)
			disconnectAll(List4)
			local CharacterContext = getCharacterContext(p3)
			
			if CharacterContext == nil then return end
			for _, InputAction in CharacterContext:GetChildren() do
				if InputAction:IsA("InputAction") and string.match(InputAction.Name, "^AbilityAction%d+$") then
					table.insert(List4, InputAction.Changed:Connect(refresh))
					table.insert(List4, InputAction:GetAttributeChangedSignal("ButtonPressedAssetId"):Connect(refresh))
					table.insert(List4, InputAction.ChildAdded:Connect(function()
						-- upvalues: v48 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
						v48()
						refresh()
					end))
					table.insert(List4, InputAction.ChildRemoved:Connect(function()
						-- upvalues: v48 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
						v48()
						refresh()
					end))
					
					for _, InputBinding in InputAction:GetChildren() do
						if InputBinding:IsA("InputBinding") then
							table.insert(List4, InputBinding.Changed:Connect(refresh))
						end
					end
				end
			end
		end
		
		local function v49()
			-- upvalues: List2 (copy), List3 (copy), List4 (copy), UserPlayerScriptsCCLIntegrationDEngineFeature (upval), StarterPlayer (upval), p3 (upval), v49 (ref), UseStateResult2 (upval), readAbilities (upval), getCharacterContext (upval), refresh (copy), v48 (ref), disconnectAll (upval)
			disconnectAll(List2)
			disconnectAll(List3)
			disconnectAll(List4)
			local PlayerModule = if UserPlayerScriptsCCLIntegrationDEngineFeature then StarterPlayer:FindFirstChild("PlayerModule") else p3
			local InputContexts = if PlayerModule then PlayerModule:FindFirstChild("InputContexts") else nil
			
			if InputContexts == nil then return end
			table.insert(List2, InputContexts.ChildAdded:Connect(function()
				-- upvalues: v49 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
				v49()
				refresh()
			end))
			table.insert(List2, InputContexts.ChildRemoved:Connect(function()
				-- upvalues: v49 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
				v49()
				refresh()
			end))
			local CharacterContext = getCharacterContext(p3)
			
			if CharacterContext ~= nil then
				table.insert(List3, CharacterContext.Changed:Connect(refresh))
				table.insert(List3, CharacterContext.ChildAdded:Connect(function()
					-- upvalues: v48 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
					v48()
					refresh()
				end))
				table.insert(List3, CharacterContext.ChildRemoved:Connect(function()
					-- upvalues: v48 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
					v48()
					refresh()
				end))
				v48()
			end
		end
		
		v2 = function()
			-- upvalues: List1 (copy), v49 (ref), StarterPlayer (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (copy), disconnectAll (upval)
			disconnectAll(List1)
			v49()
			local PlayerModule = StarterPlayer:FindFirstChild("PlayerModule")
			
			if PlayerModule ~= nil then
				table.insert(List1, PlayerModule.ChildAdded:Connect(function(Child)
					-- upvalues: v49 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
					if Child.Name == "InputContexts" then
						v49()
						refresh()
					end
				end))
				table.insert(List1, PlayerModule.ChildRemoved:Connect(function(Child)
					-- upvalues: v49 (upval), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (upval)
					if Child.Name == "InputContexts" then
						v49()
						refresh()
					end
				end))
			end
		end
		
		if UserPlayerScriptsCCLIntegrationDEngineFeature then
			table.insert(List, StarterPlayer.ChildAdded:Connect(function(Child)
				-- upvalues: v2 (ref), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (copy)
				if Child.Name == "PlayerModule" then
					v2()
					refresh()
				end
			end))
			table.insert(List, StarterPlayer.ChildRemoved:Connect(function(Child)
				-- upvalues: v2 (ref), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (copy)
				if Child.Name == "PlayerModule" then
					v2()
					refresh()
				end
			end))
			v2()
		elseif p3 ~= nil then
			table.insert(List, p3.ChildAdded:Connect(function(Child)
				-- upvalues: v49 (ref), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (copy)
				if Child.Name == "InputContexts" then
					v49()
					refresh()
				end
			end))
			table.insert(List, p3.ChildRemoved:Connect(function(Child)
				-- upvalues: v49 (ref), UseStateResult2 (upval), readAbilities (upval), p3 (upval), refresh (copy)
				if Child.Name == "InputContexts" then
					v49()
					refresh()
				end
			end))
			v49()
		end
		refresh()
		
		return function()
			-- upvalues: List (copy), List1 (copy), List2 (copy), List3 (copy), List4 (copy), disconnectAll (upval)
			disconnectAll(List)
			disconnectAll(List1)
			disconnectAll(List2)
			disconnectAll(List3)
			disconnectAll(List4)
		end
	end, { p3 })
	
	return UseStateResult
end