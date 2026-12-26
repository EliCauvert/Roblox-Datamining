-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function truncatePath(p1, p2) --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	local T = {}
	
	for i = 1, p2 do
		if p1[i] then
			T[i] = p1[i]
		end
	end
	return T
end

local function buildPath(p3, Key: number, CurrentEntry) --[[ Line: 46 | Recovered 2 calls inlined by the compiler ]]
	local T = {}
	
	for i = 1, Key - 1 do
		if p3[i] then
			T[i] = p3[i]
		end
	end
	T[Key] = CurrentEntry
	
	return T
end

return function()
	-- upvalues: UseTokensModule (copy), ReactModule (copy), buildPath (copy), truncatePath (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Time100 = UseTokensModuleResult.Time.Time_100
	local Time300 = UseTokensModuleResult.Time.Time_300
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	UseRefResult.current = UseStateResult
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy)
		if UseRefResult1.current then
			task.cancel(UseRefResult1.current)
			UseRefResult1.current = nil
		end
		if UseRefResult2.current then
			task.cancel(UseRefResult2.current)
			UseRefResult2.current = nil
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p4, CurrentEntry, p5)
		-- upvalues: UseResult (copy), UseRefResult (copy), UseStateResult2 (copy), UseRefResult1 (copy), Time100 (copy), buildPath (upval)
		UseResult()
		
		if UseRefResult.current[p4] == CurrentEntry then return end
		if p5 then
			UseStateResult2(function(p6)
				-- upvalues: p4 (copy), CurrentEntry (copy), buildPath (upval)
				return buildPath(p6, p4, CurrentEntry)
			end)
		else
			UseRefResult1.current = task.delay(Time100, function()
				-- upvalues: UseStateResult2 (upval), p4 (copy), CurrentEntry (copy), UseRefResult1 (upval), buildPath (upval)
				UseStateResult2(function(p6)
					-- upvalues: p4 (upval), CurrentEntry (upval), buildPath (upval)
					return buildPath(p6, p4, CurrentEntry)
				end)
				UseRefResult1.current = nil
			end)
		end
	end, { UseResult, Time100 })
	local UseResult2 = ReactModule.useCallback(function(p4)
		-- upvalues: UseResult (copy), UseRefResult (copy), UseRefResult2 (copy), Time300 (copy), UseStateResult2 (copy), truncatePath (upval)
		UseResult()
		
		if #UseRefResult.current >= p4 then
			UseRefResult2.current = task.delay(Time300, function()
				-- upvalues: UseStateResult2 (upval), p4 (copy), UseRefResult2 (upval), truncatePath (upval)
				UseStateResult2(function(p5)
					-- upvalues: p4 (upval), truncatePath (upval)
					if #p5 < p4 then
						return p5
					end
					return truncatePath(p5, p4 - 1)
				end)
				UseRefResult2.current = nil
			end)
		end
	end, { UseResult, Time300 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), UseStateResult2 (copy)
		UseResult()
		UseStateResult2({})
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval), UseRefResult2 (upval)
			if UseRefResult1.current then
				task.cancel(UseRefResult1.current)
			end
			if UseRefResult2.current then
				task.cancel(UseRefResult2.current)
			end
		end
	end, {})
	
	return {
		openPath = UseStateResult,
		openAtDepth = UseResult1,
		closeAtDepth = UseResult2,
		reset = UseResult3
	}
end