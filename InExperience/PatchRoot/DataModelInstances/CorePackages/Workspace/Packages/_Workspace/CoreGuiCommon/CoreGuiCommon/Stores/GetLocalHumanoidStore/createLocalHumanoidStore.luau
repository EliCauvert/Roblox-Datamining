-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("CoreGuiCommon").Parent
local SignalsModule = require(Parent.Signals)
local CryoModule = require(Parent.Cryo)
local CreateSignalFunction = SignalsModule.createSignal

return function()
	-- upvalues: CreateSignalFunction (copy), CryoModule (copy), Players (copy)
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Signal1, Signal2_1 = CreateSignalFunction({}, CryoModule.Dictionary.equals)
	local HealthChangedConnection = nil
	local DiedConnection = nil
	local ChildAddedConnection = nil
	local LocalPlayer = Players.LocalPlayer
	while not LocalPlayer do
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		LocalPlayer = Players.LocalPlayer
	end
	local Player = LocalPlayer
	
	local function updateHealthValue()
		-- upvalues: Signal (copy), Signal2_1 (copy)
		local SignalResult = Signal(false)
		Signal2_1(if SignalResult then {
			health = SignalResult.Health,
			maxHealth = SignalResult.MaxHealth,
			isDead = SignalResult.Health <= 0
		} else {})
	end
	
	local function unobserveHumanoid() --[[ Line: 52 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ChildAddedConnection (ref), HealthChangedConnection (ref), DiedConnection (ref), Signal2 (copy)
		if ChildAddedConnection then
			ChildAddedConnection:Disconnect()
			ChildAddedConnection = nil
		end
		if HealthChangedConnection then
			HealthChangedConnection:Disconnect()
			HealthChangedConnection = nil
		end
		if DiedConnection then
			DiedConnection:Disconnect()
			DiedConnection = nil
		end
		Signal2(nil)
	end
	
	local function observeHumanoid()
		-- upvalues: ChildAddedConnection (ref), HealthChangedConnection (ref), DiedConnection (ref), Signal2 (copy), Player (copy), updateHealthValue (copy), observeHumanoid (copy), unobserveHumanoid (copy)
		unobserveHumanoid()
		local Character = Player.Character
		
		if Character then
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")
			
			if Humanoid then
				Signal2(Humanoid)
				HealthChangedConnection = Humanoid.HealthChanged:Connect(updateHealthValue)
				DiedConnection = Humanoid.Died:Connect(updateHealthValue)
			else
				ChildAddedConnection = Character.ChildAdded:Connect(function(Child: Humanoid)
					-- upvalues: observeHumanoid (upval)
					if Child:IsA("Humanoid") then
						observeHumanoid()
					end
				end)
			end
		end
		updateHealthValue()
	end
	
	local CharacterAddedConnection = Player.CharacterAdded:Connect(observeHumanoid)
	local CharacterRemovingConnection = Player.CharacterRemoving:Connect(observeHumanoid)
	observeHumanoid()
	
	return {
		getLocalHumanoid = Signal,
		getHealthValue = Signal1,
		cleanup = function()
			-- upvalues: CharacterAddedConnection (copy), CharacterRemovingConnection (copy), ChildAddedConnection (ref), HealthChangedConnection (ref), DiedConnection (ref), Signal2 (copy), unobserveHumanoid (copy)
			CharacterAddedConnection:Disconnect()
			CharacterRemovingConnection:Disconnect()
			unobserveHumanoid()
		end
	}
end