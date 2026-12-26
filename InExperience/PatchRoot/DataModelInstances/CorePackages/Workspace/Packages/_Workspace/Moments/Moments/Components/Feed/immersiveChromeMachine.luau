-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

return function(p1, p2)
	local NowFunction = p2.now
	local Flag = true
	local Count = 0
	local v1 = nil
	local Count1 = 0
	local Flag1 = true
	local Flag2 = false
	local ForceShow = false
	local ForceHide = false
	local NowResult = NowFunction()
	local v2 = -math.huge
	
	local function applyShow(Str) --[[ Line: 95 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ForceHide (ref), Count (ref), NowResult (ref), NowFunction (copy), Flag (ref), p2 (copy)
		if ForceHide then return end
		Count = 0
		NowResult = NowFunction()
		
		if not Flag then
			Flag = true
			p2.setChromeVisible(true, Str)
		end
	end
	
	local function applyHide(p3)
		-- upvalues: Flag (ref), v2 (ref), NowFunction (copy), p2 (copy)
		if Flag then
			Flag = false
			v2 = NowFunction()
			p2.setChromeVisible(false, p3 or "advance")
		end
	end
	
	local function canHideAfter(p3): boolean
		-- upvalues: ForceShow (ref), Flag (ref), p1 (copy), Flag2 (ref), Flag1 (ref), NowFunction (copy), NowResult (ref)
		if ForceShow or not Flag then
			return false
		elseif p3 < p1.hideAfterAdvances then
			return false
		elseif Flag2 and not Flag1 and not p1.hideAwayFromPausedItem then
			return false
		else
			local NowResultDelta = NowFunction() - NowResult
			
			return p1.shownDwellMs <= NowResultDelta
		end
	end
	
	local function tryHide()
		-- upvalues: Count (ref), ForceShow (ref), Flag (ref), p1 (copy), Flag2 (ref), Flag1 (ref), NowFunction (copy), NowResult (ref), v2 (ref), p2 (copy)
		if not ForceShow and Flag and (not (Count < p1.hideAfterAdvances) and ((not Flag2 or Flag1 or p1.hideAwayFromPausedItem) and NowFunction() - NowResult >= p1.shownDwellMs)) then
			if not Flag then return end
			Flag = false
			v2 = NowFunction()
			p2.setChromeVisible(false, "advance")
		end
	end
	
	return {
		onActiveUpdate = function(p3, p4, p5)
			-- upvalues: v1 (ref), Flag1 (ref), Flag2 (ref), Count1 (ref), ForceHide (ref), Count (ref), NowResult (ref), NowFunction (copy), Flag (ref), p2 (copy), ForceShow (ref), p1 (copy), v2 (ref), applyShow (copy)
			local v3 = v1
			
			if v3 == nil then
				v1 = p3
				Flag1 = p4
				Flag2 = p4
				
				return
			end
			local A = p3 - v3
			v1 = p3
			
			if A ~= 0 then
				if Count1 > 0 and Count1 <= p3 then
					applyShow("endOfFeed")
				elseif A == 1 then
					Count += 1
					
					if not ForceShow and Flag and (not (Count < p1.hideAfterAdvances) and ((not Flag2 or Flag1 or p1.hideAwayFromPausedItem) and NowFunction() - NowResult >= p1.shownDwellMs)) and Flag then
						Flag = false
						v2 = NowFunction()
						p2.setChromeVisible(false, "advance")
					end
				elseif A < 0 then
					applyShow("reverse")
				else
					Count = 0
				end
				Flag2 = false
				
				return
			elseif p5 then
				return
			end
			if p4 then
				local Flag2_1: boolean = not Flag1 and Flag2
				Flag1 = true
				Flag2 = true
				
				if Flag2_1 then
					NowResult = NowFunction()
				end
				return
			elseif not Flag1 then
				return
			end
			Flag1 = false
			
			if not Flag2 then return end
			if ForceShow then return end
			if NowFunction() - v2 < p1.hiddenCooldownMs then return end
			if ForceHide then return end
			Count = 0
			NowResult = NowFunction()
			
			if not Flag then
				Flag = true
				p2.setChromeVisible(true, "pause")
			end
		end,
		setForceShow = function(Value)
			-- upvalues: ForceShow (ref), ForceHide (ref), Count (ref), NowResult (ref), NowFunction (copy), Flag (ref), p2 (copy)
			if Value == ForceShow then return end
			ForceShow = Value
			
			if ForceShow then
				if ForceHide then return end
				Count = 0
				NowResult = NowFunction()
				
				if Flag then return end
				Flag = true
				p2.setChromeVisible(true, "force")
			end
		end,
		setForceHide = function(Value)
			-- upvalues: ForceHide (ref), Flag (ref), v2 (ref), NowFunction (copy), p2 (copy), Count (ref), NowResult (ref)
			if Value == ForceHide then return end
			ForceHide = Value
			
			if ForceHide then
				if Flag then
					Flag = false
					v2 = NowFunction()
					p2.setChromeVisible(false, "force")
					
					return
				end
				return
			elseif ForceHide then
				return
			end
			Count = 0
			NowResult = NowFunction()
			
			if not Flag then
				Flag = true
				p2.setChromeVisible(true, "reveal")
			end
		end,
		setCount = function(Value)
			-- upvalues: Count1 (ref)
			Count1 = Value
		end,
		reveal = function()
			-- upvalues: ForceHide (ref), Count (ref), NowResult (ref), NowFunction (copy), Flag (ref), p2 (copy)
			if ForceHide then return end
			Count = 0
			NowResult = NowFunction()
			
			if not Flag then
				Flag = true
				p2.setChromeVisible(true, "reveal")
			end
		end,
		willHideOnNextAdvance = function(): boolean
			-- upvalues: v1 (ref), Count1 (ref), Count (ref), ForceShow (ref), Flag (ref), p1 (copy), Flag2 (ref), Flag1 (ref), NowFunction (copy), NowResult (ref)
			if Count1 > 0 and Count1 <= (v1 or 1) + 1 then
				return false
			end
			local NewCount = Count + 1
			
			if ForceShow or not Flag then
				return false
			elseif NewCount < p1.hideAfterAdvances then
				return false
			elseif Flag2 and not Flag1 and not p1.hideAwayFromPausedItem then
				return false
			else
				local NowResultDelta = NowFunction() - NowResult
				
				return p1.shownDwellMs <= NowResultDelta
			end
		end,
		isVisible = function()
			-- upvalues: Flag (ref)
			return Flag
		end
	}
end