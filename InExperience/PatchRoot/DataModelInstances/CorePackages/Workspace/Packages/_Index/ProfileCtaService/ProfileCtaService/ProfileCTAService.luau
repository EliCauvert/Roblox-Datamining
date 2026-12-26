-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ProfileCTAStore = require(script:FindFirstAncestor("ProfileCtaService").Parent.DataHydration).Profile.ProfileCTAStore
local CreateProfileCTAEventListenerModule = require(script.Parent.createProfileCTAEventListener)

local function createProfileCTAService()
	-- upvalues: ProfileCTAStore (copy), CreateProfileCTAEventListenerModule (copy)
	local Count = 0
	local T = {}
	local GetResult = ProfileCTAStore.get()
	
	local function refetchCTA(Key) --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: GetResult (copy)
		GetResult.getCTA(Key, true)
	end
	
	local _ = CreateProfileCTAEventListenerModule(function(Key)
		-- upvalues: Count (ref), GetResult (copy), T (copy), refetchCTA (copy)
		if Count > 0 then
			refetchCTA(Key)
		else
			T[Key] = true
		end
	end)
	
	local function enableRealTimeUpdates()
		-- upvalues: Count (ref)
		Count += 1
	end
	
	local function disableRealTimeUpdates() --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Count (ref)
		Count -= 1
		
		if Count < 0 then
			error("ProfileCTAService: disableRealTimeUpdates called more times than enableRealTimeUpdates. consumerConnectionCount: " .. tostring(Count))
		end
	end
	
	return {
		connectRealTimeUpdates = function()
			-- upvalues: Count (ref), disableRealTimeUpdates (copy)
			Count += 1
			local Flag = false
			
			return {
				Disconnect = function()
					-- upvalues: Flag (ref), Count (upval), disableRealTimeUpdates (upval)
					if Flag then return end
					Flag = true
					disableRealTimeUpdates()
				end
			}
		end,
		getProfileCTA = function(Key)
			-- upvalues: T (copy), GetResult (copy)
			local Flag = false
			
			if T[Key] then
				Flag = true
				T[Key] = nil
			end
			return GetResult.getCTA(Key, Flag)
		end,
		getProfileCTAs = function(List)
			-- upvalues: T (copy), GetResult (copy)
			local T1 = {}
			
			for _, Value in ipairs(List) do
				if T[Value] then
					T1[Value] = true
					T[Value] = nil
				else
					T1[Value] = false
				end
			end
			return GetResult.getBatchCTAs(List, T1)
		end
	}
end

return (createProfileCTAService())