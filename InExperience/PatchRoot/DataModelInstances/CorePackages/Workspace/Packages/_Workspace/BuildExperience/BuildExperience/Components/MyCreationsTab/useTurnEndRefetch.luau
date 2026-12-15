local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.DataHydration.CreatorAgentChat)

local function ignorePromiseRejection() end

return function(Current, Current1, Current2)
	-- upvalues: ReactModule (copy), ignorePromiseRejection (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef(Current1)
	UseRefResult1.current = Current1
	local UseRefResult2 = ReactModule.useRef(Current2)
	UseRefResult2.current = Current2
	local UseRefResult3 = ReactModule.useRef({})
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef({})
	local UseRefResult6 = ReactModule.useRef(true)
	local UseRefResult7 = ReactModule.useRef({})
	local UseRefResult8 = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult6 (copy), UseRefResult4 (copy), UseRefResult5 (copy)
		UseRefResult6.current = true
		
		return function()
			-- upvalues: UseRefResult6 (upval), UseRefResult4 (upval), UseRefResult5 (upval)
			UseRefResult6.current = false
			
			if UseRefResult4.current ~= nil then
				task.cancel(UseRefResult4.current)
				UseRefResult4.current = nil
			end
			for i in UseRefResult5.current do
				task.cancel(i)
			end
			UseRefResult5.current = {}
		end
	end, {})
	
	local function isAnyStillGoing(List): boolean
		-- upvalues: UseRefResult1 (copy)
		for _, value in UseRefResult1.current do
			if (value.sessionStatus == "working" or value.sessionStatus == "waiting_on_client") and table.find(List, value.sessionId) then
				return true
			end
		end
		return false
	end
	
	local function fetch(Current, Current1)
		-- upvalues: UseRefResult2 (copy), UseRefResult7 (copy), UseRefResult8 (copy), UseRefResult (copy), ignorePromiseRejection (upval), UseRefResult6 (copy), UseRefResult5 (copy), isAnyStillGoing (copy), fetch (copy)
		if UseRefResult2.current then
			UseRefResult.current():catch(ignorePromiseRejection):andThen(function()
				-- upvalues: Current1 (copy), UseRefResult6 (upval), UseRefResult5 (upval), isAnyStillGoing (upval), fetch (upval)
				if #Current1 ~= 0 and UseRefResult6.current then
					local DelayedThread = nil
					DelayedThread = task.delay(3, function()
						-- upvalues: UseRefResult5 (upval), DelayedThread (ref), isAnyStillGoing (upval), Current1 (upval), fetch (upval)
						UseRefResult5.current[DelayedThread] = nil
						
						if isAnyStillGoing(Current1) then
							fetch(Current1, {})
						end
					end)
					UseRefResult5.current[DelayedThread] = true
					
					return
				end
			end)
			
			return
		else
			table.move(Current, 1, #Current, #UseRefResult7.current + 1, UseRefResult7.current)
			table.move(Current1, 1, #Current1, #UseRefResult8.current + 1, UseRefResult8.current)
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: Current2 (copy), UseRefResult7 (copy), UseRefResult8 (copy), fetch (copy)
		if Current2 and #UseRefResult7.current > 0 then
			local Current = UseRefResult7.current
			local Current1 = UseRefResult8.current
			UseRefResult7.current = {}
			UseRefResult8.current = {}
			fetch(Current, Current1)
		end
	end, { Current2 })
	
	return ReactModule.useCallback(function(List)
		-- upvalues: UseRefResult3 (copy), UseRefResult4 (copy), fetch (copy)
		for _, value in List do
			table.insert(UseRefResult3.current, value)
		end
		if UseRefResult4.current == nil then
			UseRefResult4.current = task.delay(0, function()
				-- upvalues: UseRefResult4 (upval), UseRefResult3 (upval), fetch (upval)
				UseRefResult4.current = nil
				local Current = UseRefResult3.current
				UseRefResult3.current = {}
				fetch(Current, Current)
			end)
			
			return
		end
	end, {})
end