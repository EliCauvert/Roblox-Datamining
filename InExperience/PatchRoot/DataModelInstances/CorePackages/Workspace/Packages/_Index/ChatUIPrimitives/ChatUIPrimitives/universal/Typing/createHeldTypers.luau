local SignalsModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Signals)
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.TypingTypes)
local config = { phase = "hidden", userIds = {} }

local function _(List, p1): boolean
	if #List ~= #p1 then
		return false
	end
	for i, value in List do
		if p1[i] ~= value then
			return false
		end
	end
	return true
end

return function(p2)
	-- upvalues: ConstantsModule (copy), SignalsModule (copy), config (copy)
	local Clock = p2.clock
	local GetHoldSeconds = p2.getHoldSeconds or function()
		-- upvalues: ConstantsModule (upval)
		return ConstantsModule.HOLD_SECONDS
	end
	local GetCollapseSeconds = p2.getCollapseSeconds or function()
		-- upvalues: ConstantsModule (upval)
		return ConstantsModule.COLLAPSE_SECONDS
	end
	local GetMinTransitionSeconds = p2.getMinTransitionSeconds or function()
		-- upvalues: ConstantsModule (upval)
		return ConstantsModule.MIN_TRANSITION_SECONDS
	end
	local Signal, Signal2 = SignalsModule.createSignal(config)
	local DelayResult: (() -> ())? = nil
	local Tbl = {}
	local Flag = false
	local DelayResult1: (() -> ())? = nil
	local NowResult = nil
	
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
		-- upvalues: NowResult (ref), Clock (copy)
		NowResult = Clock.now()
	end
	
	local _ = function(): number
		-- upvalues: NowResult (ref), GetMinTransitionSeconds (copy), Clock (copy)
		local NowResult1 = NowResult
		
		if NowResult1 == nil then
			return 0
		else
			local NowResultDelta = NowResult1 + GetMinTransitionSeconds() - Clock.now()
			
			return if NowResultDelta > 0.000001 then NowResultDelta else 0
		end
	end
	
	local _ = function(UserIds, Phase)
		-- upvalues: Signal (copy), Tbl (copy), Signal2 (copy), config (upval)
		local SignalResult = Signal(false)
		
		if SignalResult.phase == Phase then
			local UserIds1 = SignalResult.userIds
			local Flag = nil
			
			if #UserIds1 == #UserIds then
				Flag = true
				
				for i, value in UserIds1 do
					if UserIds[i] ~= value then
						Flag = false
						break
					end
				end
			else
				Flag = false
			end
			if Flag then return end
		end
		if Phase == "hidden" then
			table.clear(Tbl)
			Signal2(config)
			
			return
		else
			Signal2({ userIds = UserIds, phase = Phase })
		end
	end
	
	local function hideNow()
		-- upvalues: DelayResult (ref), DelayResult1 (ref), Signal (copy), NowResult (ref), Clock (copy), Tbl (copy), Signal2 (copy), config (upval)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		if Signal(false).phase ~= "hidden" then
			NowResult = Clock.now()
		end
		local t = {}
		local SignalResult = Signal(false)
		
		if SignalResult.phase == "hidden" then
			local UserIds = SignalResult.userIds
			local Flag = nil
			
			if #UserIds == #t then
				Flag = true
				
				for i, userId in UserIds do
					if t[i] ~= userId then
						Flag = false
						break
					end
				end
			else
				Flag = false
			end
			if Flag then return end
		end
		table.clear(Tbl)
		Signal2(config)
	end
	
	local function collapse()
		-- upvalues: DelayResult (ref), NowResult (ref), GetMinTransitionSeconds (copy), Clock (copy), collapse (copy), Signal (copy), Signal2 (copy), GetCollapseSeconds (copy), Tbl (copy), config (upval)
		DelayResult = nil
		local NowResult1 = NowResult
		local v1 = nil
		
		if NowResult1 == nil then
			v1 = 0
		else
			local NowResultDelta = NowResult1 + GetMinTransitionSeconds() - Clock.now()
			v1 = if NowResultDelta > 0.000001 then NowResultDelta else 0
		end
		if v1 > 0 then
			DelayResult = Clock.delay(v1, collapse)
			
			return
		end
		NowResult = Clock.now()
		local UserIds = {}
		local SignalResult = Signal(false)
		repeat
			if SignalResult.phase == "collapsing" then
				local UserIds1 = SignalResult.userIds
				local Flag = nil
				
				if #UserIds1 == #UserIds then
					Flag = true
					
					for i, value in UserIds1 do
						if UserIds[i] ~= value then
							Flag = false
							break
						end
					end
				else
					Flag = false
				end
				if Flag then break end
			end
			Signal2({ phase = "collapsing", userIds = UserIds })
		until true
		DelayResult = Clock.delay(GetCollapseSeconds(), function()
			-- upvalues: DelayResult (upval), Signal (upval), Tbl (upval), Signal2 (upval), config (upval)
			DelayResult = nil
			local t = {}
			local SignalResult = Signal(false)
			
			if SignalResult.phase == "hidden" then
				local UserIds = SignalResult.userIds
				local Flag = nil
				
				if #UserIds == #t then
					Flag = true
					
					for i, userId in UserIds do
						if t[i] ~= userId then
							Flag = false
							break
						end
					end
				else
					Flag = false
				end
				if Flag then return end
			end
			table.clear(Tbl)
			Signal2(config)
		end)
	end
	
	local function apply(Displayed, IsStabilized)
		-- upvalues: DelayResult1 (ref), Signal (copy), NowResult (ref), GetMinTransitionSeconds (copy), Clock (copy), apply (copy), p2 (copy), Tbl (copy), DelayResult (ref), Signal2 (copy), Flag (ref), hideNow (copy), GetHoldSeconds (copy), collapse (copy)
		if #Displayed == 0 and DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		if #Displayed > 0 and IsStabilized and Signal(false).phase == "hidden" then
			local NowResult1 = NowResult
			local v2 = nil
			
			if NowResult1 == nil then
				v2 = 0
			else
				local NowResultDelta = NowResult1 + GetMinTransitionSeconds() - Clock.now()
				v2 = if NowResultDelta > 0.000001 then NowResultDelta else 0
			end
			if v2 <= 0 then
				NowResult = Clock.now()
			else
				if DelayResult1 == nil then
					DelayResult1 = Clock.delay(v2, function()
						-- upvalues: DelayResult1 (upval), apply (upval), p2 (upval)
						DelayResult1 = nil
						apply(p2.getDisplayed(false), p2.getIsStabilized(false))
					end)
				end
				return
			end
		end
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		for _, value in Displayed do
			Tbl[value] = true
		end
		if #Displayed > 0 then
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			local SignalResult = Signal(false)
			
			if SignalResult.phase == "shown" then
				local UserIds = SignalResult.userIds
				local Flag1 = nil
				
				if #UserIds == #Displayed then
					Flag1 = true
					
					for i, userId in UserIds do
						if Displayed[i] ~= userId then
							Flag1 = false
							break
						end
					end
				else
					Flag1 = false
				end
				if Flag1 then return end
			end
			Signal2({ phase = "shown", userIds = Displayed })
			
			return
		else
			if not IsStabilized or Flag then
				hideNow()
				
				return
			end
			if Signal(false).phase == "shown" then
				local UserIds = {}
				local SignalResult = Signal(false)
				repeat
					if SignalResult.phase == "shown" then
						local UserIds1 = SignalResult.userIds
						local Flag2 = nil
						
						if #UserIds1 == #UserIds then
							Flag2 = true
							
							for i1, value1 in UserIds1 do
								if UserIds[i1] ~= value1 then
									Flag2 = false
									break
								end
							end
						else
							Flag2 = false
						end
						if Flag2 then break end
					end
					Signal2({ phase = "shown", userIds = UserIds })
				until true
				if DelayResult == nil then
					DelayResult = Clock.delay(GetHoldSeconds(), collapse)
				end
			end
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: apply (copy), p2 (copy)
		apply(p2.getDisplayed(p3), p2.getIsStabilized(p3))
	end)
	
	return {
		getState = Signal,
		release = function(p3, Callback: () -> ())
			-- upvalues: Tbl (copy), Flag (ref), p2 (copy), Signal (copy), hideNow (copy)
			local IsEntry: boolean = p3 ~= nil and Tbl[p3] == true
			Flag = IsEntry
			Callback()
			Flag = false
			
			if #p2.getDisplayed(false) == 0 and (IsEntry or Signal(false).phase ~= "hidden") then
				hideNow()
			end
		end,
		destroy = function()
			-- upvalues: Effect (copy), DelayResult (ref), DelayResult1 (ref), Tbl (copy)
			Effect()
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			table.clear(Tbl)
		end
	}
end