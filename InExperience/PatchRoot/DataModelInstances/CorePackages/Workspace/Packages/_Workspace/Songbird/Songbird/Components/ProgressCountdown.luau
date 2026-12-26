-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local CryoModule = require(Songbird.Parent.Cryo)
local ReactModule = require(Songbird.Parent.React)
local FoundationModule = require(Songbird.Parent.Foundation)
local UseCallbackFunction = ReactModule.useCallback
local Config = { counterType = "Remaining" }

local function secondsToHHM(Ceiled: number): string
	local FlooredCeiled = math.floor(Ceiled / 3600)
	local FlooredCeiled1 = math.floor(Ceiled % 3600 / 60)
	local CeiledRemainder = Ceiled % 60
	
	if FlooredCeiled > 0 then
		return string.format("%i:%02i:%02i", FlooredCeiled, FlooredCeiled1, CeiledRemainder)
	else
		return string.format("%i:%02i", FlooredCeiled1, CeiledRemainder)
	end
end

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseCallbackFunction (copy), secondsToHHM (copy), ReactModule (copy), FoundationModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local UseCallbackResult = UseCallbackFunction(function(Value: number)
		-- upvalues: JoinResult (copy), secondsToHHM (upval)
		if JoinResult.counterType == "Remaining" then
			return "-" .. secondsToHHM((math.floor(JoinResult.timeLength - Value)))
		else
			return secondsToHHM((math.ceil(Value)))
		end
	end, { JoinResult.timeLength })
	
	return ReactModule.createElement(FoundationModule.Text, {
		tag = {
			["auto-xy text-label-medium content-muted"] = true,
			["align-x-right"] = JoinResult.counterType == "Remaining"
		},
		Text = JoinResult.timePosition:map(UseCallbackResult),
		LayoutOrder = JoinResult.LayoutOrder
	})
end