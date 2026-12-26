-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local MemoFunction = ReactModule.memo
local UseEffectFunction = ReactModule.useEffect
local UseRefFunction = ReactModule.useRef
local UsePreviousFunction = RoactUtilsModule.Hooks.usePrevious

function ExternalNavigationHandler(p1)
	-- upvalues: UseRefFunction (copy), UseEffectFunction (copy), UsePreviousFunction (copy)
	local function v3() --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy)
		return p1.requestId ~= p1.completedRequestId and p1.screen
	end
	
	local UseRefResult = UseRefFunction({})
	
	local function v5()
		-- upvalues: p1 (copy), UseRefResult (copy)
		local Screen = p1.screen
		local NavigationByScreenEntry: (any) -> () = p1.navigationByScreen[Screen]
		
		if NavigationByScreenEntry then
			NavigationByScreenEntry(p1.params)
		else
			assert(UseRefResult.current, "Queue for ExternalNavigationHandler can't be nil")
			local CurrentEntry = UseRefResult.current[Screen] or {}
			table.insert(CurrentEntry, p1.params)
			UseRefResult.current[Screen] = CurrentEntry
		end
		p1.completeExternalNavigation(p1.requestId)
	end
	
	UseEffectFunction(function()
		-- upvalues: p1 (copy), v5 (copy), v3 (copy)
		if v3() then
			v5()
		end
	end, { p1.requestId, p1.completedRequestId, p1.screen })
	local UsePreviousResult = UsePreviousFunction(p1.navigationByScreen)
	UseEffectFunction(function()
		-- upvalues: UseRefResult (copy), UsePreviousResult (copy), p1 (copy)
		assert(UseRefResult.current, "Queue for ExternalNavigationHandler can't be nil")
		
		if UsePreviousResult == nil then return end
		for i, Value in pairs(UseRefResult.current) do
			assert(UsePreviousResult, "")
			local NavigationByScreenEntry: (any) -> () = p1.navigationByScreen[i]
			
			if UsePreviousResult[i] ~= NavigationByScreenEntry and NavigationByScreenEntry then
				for _, Value1 in ipairs(Value) do
					NavigationByScreenEntry(Value1)
				end
				UseRefResult.current[i] = nil
			end
		end
	end, { p1.navigationByScreen })
	
	return nil
end

return MemoFunction(ExternalNavigationHandler)