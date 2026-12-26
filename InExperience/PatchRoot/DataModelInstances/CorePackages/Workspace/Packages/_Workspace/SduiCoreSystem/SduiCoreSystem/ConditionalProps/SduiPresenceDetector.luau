-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes)
local CheckPresenceConditionsModule = require(SduiCoreSystem.ConditionalProps.checkPresenceConditions)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), CheckPresenceConditionsModule (copy), SignalsModule (copy)
	local AllConditionalProps = p1.allConditionalProps
	local SetFailedPresencePropIndexesFunction = p1.setFailedPresencePropIndexes
	local GetInGameFriendsByGameFunction = p1.sduiContext.dataStore.social.getInGameFriendsByGame
	ReactModule.useLayoutEffect(function()
		-- upvalues: CheckPresenceConditionsModule (upval), AllConditionalProps (copy), SetFailedPresencePropIndexesFunction (copy), GetInGameFriendsByGameFunction (copy), SignalsModule (upval)
		local T = {}
		
		local function checkConditions(p2)
			-- upvalues: CheckPresenceConditionsModule (upval), AllConditionalProps (upval), T (ref), SetFailedPresencePropIndexesFunction (upval)
			local CheckPresenceConditionsModuleResult = CheckPresenceConditionsModule(AllConditionalProps, p2)
			local Flag: boolean? = nil
			
			for i, Value in CheckPresenceConditionsModuleResult do
				if not not T[i] ~= not not Value then
					Flag = true
					break
				end
			end
			if not Flag then
				for i1, Value1 in T do
					if not not CheckPresenceConditionsModuleResult[i1] ~= not not Value1 then
						Flag = true
						break
					end
				end
			end
			if Flag then
				T = CheckPresenceConditionsModuleResult
				SetFailedPresencePropIndexesFunction(CheckPresenceConditionsModuleResult)
			end
		end
		
		checkConditions(GetInGameFriendsByGameFunction(false))
		
		return SignalsModule.createEffect(function(p3)
			-- upvalues: checkConditions (copy), GetInGameFriendsByGameFunction (upval)
			checkConditions(GetInGameFriendsByGameFunction(p3))
		end)
	end, {
		GetInGameFriendsByGameFunction,
		AllConditionalProps,
		SetFailedPresencePropIndexesFunction
	})
	
	return nil
end)