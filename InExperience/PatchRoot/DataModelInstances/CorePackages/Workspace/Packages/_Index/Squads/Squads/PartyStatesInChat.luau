local ReactModule = require(script:FindFirstAncestor("Squads").Parent.React)
local ObserveFirstOnScreen = require(script.observeFirstOnScreen).observeFirstOnScreen
local PartyStatesInChatIxpLayer = game:DefineFastString("PartyStatesInChatIxpLayer", "Social.AppChat")
local v1 = nil

local function defaultExposureLogger(LayerName)
	-- upvalues: v1 (ref)
	if v1 ~= nil or game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
		local V3 = v1 or game:GetService("IXPService")
		pcall(function()
			-- upvalues: V3 (copy), LayerName (copy)
			V3:LogFlagLinkedUserLayerExposure(LayerName)
		end)
		
		return
	end
end

local Callback = defaultExposureLogger
local Callback1 = ObserveFirstOnScreen
local Flag = false
local PartyStatesInChatModule = {
	FFlagPartyStatesInChat = game:DefineFastFlag("PartyStatesInChat", false),
	FFlagPartyStatesInChatIxpEnabled = game:DefineFastFlag("PartyStatesInChatIxpEnabled", false),
	getIxpLayer = function()
		-- upvalues: PartyStatesInChatIxpLayer (copy)
		return PartyStatesInChatIxpLayer
	end,
	logExposure = function()
		-- upvalues: Flag (ref), Callback (ref), PartyStatesInChatIxpLayer (copy)
		if not Flag then
			Flag = true
			Callback(PartyStatesInChatIxpLayer)
			
			return
		end
	end
}

function PartyStatesInChatModule.useLogExposure(Enabled, p1)
	-- upvalues: ReactModule (copy), Flag (ref), Callback1 (ref), PartyStatesInChatModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local P1 = p1 or UseRefResult
	local IsEnabled = Enabled ~= false
	ReactModule.useEffect(function()
		-- upvalues: P1 (copy), IsEnabled (copy), Flag (upval), Callback1 (upval), PartyStatesInChatModule (upval)
		local v2 = nil
		local Current = P1.current
		
		if IsEnabled and Current ~= nil and not Flag then
			v2 = Callback1(Current, PartyStatesInChatModule.logExposure)
		end
		return v2
	end, { IsEnabled })
	
	return P1
end

function PartyStatesInChatModule._setExposureLoggerForTesting(p1)
	-- upvalues: Callback (ref), defaultExposureLogger (copy)
	Callback = p1 or defaultExposureLogger
end

function PartyStatesInChatModule._setIxpServiceForTesting(p1)
	-- upvalues: v1 (ref)
	v1 = p1
end

function PartyStatesInChatModule._setOnScreenObserverForTesting(p1)
	-- upvalues: Callback1 (ref), ObserveFirstOnScreen (copy)
	Callback1 = p1 or ObserveFirstOnScreen
end

function PartyStatesInChatModule._resetForTesting()
	-- upvalues: Flag (ref), v1 (ref), Callback (ref), defaultExposureLogger (copy), Callback1 (ref), ObserveFirstOnScreen (copy)
	Flag = false
	v1 = nil
	Callback = defaultExposureLogger
	Callback1 = ObserveFirstOnScreen
end

return PartyStatesInChatModule