local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.TypingTypes)
local DefaultClockModule = require(script.Parent.defaultClock)

local function _(Text: string): boolean
	return string.find(Text, "%S") ~= nil and string.find(Text, "^%s*/") == nil
end

return function(p1)
	-- upvalues: DefaultClockModule (copy), ConstantsModule (copy)
	local Transport = p1.transport
	local Clock = p1.clock or DefaultClockModule
	local Draft = ""
	local Focused = false
	local Destination = nil
	local Destination1 = nil
	local NowResult = 0
	local DelayResult: (() -> ())? = nil
	local Flag = false
	local Flag1 = false
	local DelayResult1: (() -> ())? = nil
	local Flag2 = false
	
	local function _()
		-- upvalues: DelayResult (ref)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult1 (ref)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult (ref), DelayResult1 (ref), Destination1 (ref), Transport (copy)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		local Destination = Destination1
		
		if Destination then
			Destination1 = nil
			Transport.setTyping(Destination, false)
		end
	end
	
	local Callback = nil
	
	local _ = function()
		-- upvalues: DelayResult1 (ref), Clock (copy), ConstantsModule (upval), Flag1 (ref), DelayResult (ref), Destination1 (ref), Transport (copy)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		DelayResult1 = Clock.delay(ConstantsModule.IDLE_STOP_SECONDS, function()
			-- upvalues: DelayResult1 (upval), Flag1 (upval), DelayResult (upval), Destination1 (upval), Transport (upval)
			DelayResult1 = nil
			Flag1 = true
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			local v1 = Destination1
			
			if v1 then
				Destination1 = nil
				Transport.setTyping(v1, false)
			end
		end)
	end
	
	local function tick()
		-- upvalues: DelayResult (ref), Destination1 (ref), Clock (copy), NowResult (ref), ConstantsModule (upval), Flag (ref), DelayResult1 (ref), Transport (copy), Callback (ref)
		DelayResult = nil
		local Destination = Destination1
		
		if Destination == nil then return end
		if ConstantsModule.MAX_TYPING_SECONDS > Clock.now() - NowResult then
			Transport.setTyping(Destination, true)
			Callback()
			
			return
		end
		Flag = true
		
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		local Destination1 = Destination1
		
		if Destination1 then
			Destination1 = nil
			Transport.setTyping(Destination1, false)
		end
	end
	
	Callback = function()
		-- upvalues: ConstantsModule (upval), Clock (copy), NowResult (ref), DelayResult (ref), tick (copy)
		DelayResult = Clock.delay(math.min(ConstantsModule.HEARTBEAT_SECONDS, ConstantsModule.MAX_TYPING_SECONDS - (Clock.now() - NowResult)), tick)
	end
	
	local function update()
		-- upvalues: Flag2 (ref), Destination1 (ref), Destination (ref), DelayResult (ref), DelayResult1 (ref), Transport (copy), Focused (ref), Flag (ref), Flag1 (ref), Draft (ref), NowResult (ref), Clock (copy), Callback (ref), ConstantsModule (upval)
		if Flag2 then return end
		if Destination1 ~= nil and Destination1 ~= Destination then
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			local Destination2 = Destination1
			
			if Destination2 then
				Destination1 = nil
				Transport.setTyping(Destination2, false)
			end
		end
		local NoFoundAt: boolean = Focused
		
		if NoFoundAt then
			NoFoundAt = false
			
			if Destination ~= nil then
				NoFoundAt = not Flag
				
				if NoFoundAt then
					NoFoundAt = not Flag1
					
					if NoFoundAt then
						local Text: string = Draft
						NoFoundAt = string.find(Text, "%S") ~= nil and string.find(Text, "^%s*/") == nil
					end
				end
			end
		end
		if NoFoundAt then
			if Destination1 == nil and Destination ~= nil then
				Destination1 = Destination
				NowResult = Clock.now()
				Transport.setTyping(Destination, true)
				Callback()
				
				if DelayResult1 then
					DelayResult1()
					DelayResult1 = nil
				end
				DelayResult1 = Clock.delay(ConstantsModule.IDLE_STOP_SECONDS, function()
					-- upvalues: DelayResult1 (upval), Flag1 (upval), DelayResult (upval), Destination1 (upval), Transport (upval)
					DelayResult1 = nil
					Flag1 = true
					
					if DelayResult then
						DelayResult()
						DelayResult = nil
					end
					if DelayResult1 then
						DelayResult1()
						DelayResult1 = nil
					end
					local v1 = Destination1
					
					if v1 then
						Destination1 = nil
						Transport.setTyping(v1, false)
					end
				end)
			end
			return
		else
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			local Destination3 = Destination1
			
			if Destination3 then
				Destination1 = nil
				Transport.setTyping(Destination3, false)
			end
		end
	end
	
	return {
		setDraft = function(Value)
			-- upvalues: Draft (ref), Flag (ref), Flag1 (ref), update (copy), Destination1 (ref), DelayResult1 (ref), Clock (copy), ConstantsModule (upval), DelayResult (ref), Transport (copy)
			local IsNotValueMatch = Value ~= Draft
			Draft = Value
			
			if Value == "" then
				Flag = false
			end
			if IsNotValueMatch then
				Flag1 = false
			end
			update()
			
			if IsNotValueMatch and Destination1 ~= nil then
				if DelayResult1 then
					DelayResult1()
					DelayResult1 = nil
				end
				DelayResult1 = Clock.delay(ConstantsModule.IDLE_STOP_SECONDS, function()
					-- upvalues: DelayResult1 (upval), Flag1 (upval), DelayResult (upval), Destination1 (upval), Transport (upval)
					DelayResult1 = nil
					Flag1 = true
					
					if DelayResult then
						DelayResult()
						DelayResult = nil
					end
					if DelayResult1 then
						DelayResult1()
						DelayResult1 = nil
					end
					local v1 = Destination1
					
					if v1 then
						Destination1 = nil
						Transport.setTyping(v1, false)
					end
				end)
			end
		end,
		setFocused = function(Value)
			-- upvalues: Focused (ref), update (copy)
			Focused = Value
			update()
		end,
		setDestination = function(Value)
			-- upvalues: Destination (ref), update (copy)
			Destination = Value
			update()
		end,
		destroy = function()
			-- upvalues: Flag2 (ref), DelayResult (ref), DelayResult1 (ref), Destination1 (ref), Transport (copy)
			Flag2 = true
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			local Destination = Destination1
			
			if Destination then
				Destination1 = nil
				Transport.setTyping(Destination, false)
			end
		end
	}
end