-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.Foundation)
local FFlagLuaAppSduiFullTakeoverEnabled = require(Parent.SharedFlags).FFlagLuaAppSduiFullTakeoverEnabled
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)

local function createSduiTokensStore()
	-- upvalues: SignalsModule (copy), FFlagLuaAppSduiFullTakeoverEnabled (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local T = if FFlagLuaAppSduiFullTakeoverEnabled then {} else nil
	
	local function getAppPageTokensSignal(p1, Key)
		-- upvalues: SignalsModule (upval), Signal (copy)
		local v1 = p1[Key]
		
		if v1 == nil then
			local Signal1, Signal2 = SignalsModule.createSignal(nil)
			v1 = {
				get = SignalsModule.createComputed(function(p2)
					-- upvalues: Signal1 (copy), Signal (upval)
					return Signal1(p2) or Signal(p2)
				end),
				setOverride = Signal2
			}
			p1[Key] = v1
		end
		return v1
	end
	
	return {
		getTokens = function(p1, p2)
			-- upvalues: FFlagLuaAppSduiFullTakeoverEnabled (upval), T (copy), getAppPageTokensSignal (copy), Signal (copy), SduiLoggerModule (upval), SduiErrorsModule (upval)
			local GetResult = if FFlagLuaAppSduiFullTakeoverEnabled and T then getAppPageTokensSignal(T, p2).get(p1) else Signal(p1)
			
			if GetResult == nil then
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.GetNilTokens, { message = "Getting tokens before they were set" }, p2)
			end
			return GetResult
		end,
		setTokens = Signal2,
		setTokensForAppPage = function(p1, p2)
			-- upvalues: FFlagLuaAppSduiFullTakeoverEnabled (upval), T (copy), getAppPageTokensSignal (copy)
			if FFlagLuaAppSduiFullTakeoverEnabled and T ~= nil then
				getAppPageTokensSignal(T, p1).setOverride(p2)
			end
		end
	}
end

local v1 = nil

return function()
	-- upvalues: v1 (ref), createSduiTokensStore (copy)
	if v1 == nil then
		v1 = createSduiTokensStore()
	end
	return v1
end