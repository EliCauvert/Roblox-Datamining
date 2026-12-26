-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("GameDetail").Parent
local SignalsModule = require(Parent.Signals)
local FFlagLuaAppDismissUnlockUpsell = require(Parent.SharedFlags).FFlagLuaAppDismissUnlockUpsell
local Signal, Signal2 = SignalsModule.createSignal(false)

local function getIsAgeCheckUpsellDismissed(p1)
	-- upvalues: Signal (copy)
	return Signal(p1)
end

local function setAgeCheckUpsellDismissed()
	-- upvalues: Signal2 (copy)
	Signal2(true)
end

local function getLocalPlayerUserId() --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Players (copy)
	local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
	
	return if UserId == nil or UserId <= 0 then nil else UserId
end

if FFlagLuaAppDismissUnlockUpsell then
	local LocalPlayerUserId = getLocalPlayerUserId()
	Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
		-- upvalues: Players (copy), LocalPlayerUserId (ref), Signal2 (copy), getLocalPlayerUserId (copy)
		local LocalPlayerUserId1 = getLocalPlayerUserId()
		
		if LocalPlayerUserId1 ~= LocalPlayerUserId then
			LocalPlayerUserId = LocalPlayerUserId1
			Signal2(false)
		end
	end)
end
return {
	getIsAgeCheckUpsellDismissed = getIsAgeCheckUpsellDismissed,
	setAgeCheckUpsellDismissed = setAgeCheckUpsellDismissed
}