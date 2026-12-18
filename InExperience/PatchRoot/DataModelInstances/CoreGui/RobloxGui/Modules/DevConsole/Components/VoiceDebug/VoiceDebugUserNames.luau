local VoiceDebugUserNamesModule = {}
VoiceDebugUserNamesModule.__index = VoiceDebugUserNamesModule

function VoiceDebugUserNamesModule.new(_onResolved, p1, p2)
	-- upvalues: VoiceDebugUserNamesModule (copy)
	return (setmetatable({
		_players = p1 or game:GetService("Players"),
		_onResolved = _onResolved,
		_clock = p2 or os.clock,
		_names = {},
		_inFlight = {},
		_retryAfter = {}
	}, VoiceDebugUserNamesModule))
end

function VoiceDebugUserNamesModule:get(p1)
	local Number: number? = tonumber(p1)
	
	if Number == nil or Number <= 0 or Number % 1 ~= 0 then
		return nil
	end
	local Name = self._names[Number]
	
	if Name then
		return Name
	end
	local Player = self._players:GetPlayerByUserId(Number)
	
	if Player then
		self._names[Number] = Player.Name
		
		return Player.Name
	end
	local RetryAfterEntry = self._retryAfter[Number]
	
	if not self._inFlight[Number] and (RetryAfterEntry == nil or RetryAfterEntry <= self._clock()) then
		self._inFlight[Number] = true
		local Flag = true
		task.spawn(function()
			-- upvalues: self (copy), Number (copy), Flag (ref)
			local Success, Result = pcall(self._players.GetNameFromUserIdAsync, self._players, Number)
			self._inFlight[Number] = nil
			
			if Success and type(Result) == "string" and Result ~= "" then
				self._names[Number] = Result
				self._retryAfter[Number] = nil
				
				if not Flag then
					self._onResolved()
					
					return
				end
			else
				self._retryAfter[Number] = self._clock() + 60
			end
		end)
		Flag = false
	end
	return self._names[Number]
end

VoiceDebugUserNamesModule.RETRY_SECONDS = 60

return VoiceDebugUserNamesModule