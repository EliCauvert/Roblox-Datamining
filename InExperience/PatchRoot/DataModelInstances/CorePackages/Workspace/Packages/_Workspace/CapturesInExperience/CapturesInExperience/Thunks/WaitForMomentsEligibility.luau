-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent
local CheckMomentsEligibilityModule = require(Parent.Thunks.CheckMomentsEligibility)
local ConstantsModule = require(Parent.Constants)
local Meta = if require(Parent.Flags.FFlagCapturesInExpLazyMomentsEligibility) then setmetatable({}, { __mode = "k" }) else nil

return function(p1, p2, p3)
	-- upvalues: Meta (copy), CheckMomentsEligibilityModule (copy), ConstantsModule (copy)
	return function(Key)
		-- upvalues: Meta (upval), p1 (copy), p3 (copy), CheckMomentsEligibilityModule (upval), p2 (copy), ConstantsModule (upval)
		local Entry = Meta[Key] or {}
		Meta[Key] = Entry
		local Entry1 = Entry[p1] or {}
		Entry[p1] = Entry1
		local Entry2 = if p3 then Entry1[p3] else nil
		
		if Entry2 and Entry2.isKnownInTime ~= nil then
			return Entry2.isKnownInTime
		end
		local DispatchResult = Key:dispatch(CheckMomentsEligibilityModule(p1))
		local Flag = false
		DispatchResult:andThen(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		
		if Entry2 == nil then
			local Data = { deadline = os.clock() + p2 }
			Entry2 = Data
			
			if p3 then
				for i, Value in Entry1 do
					if ConstantsModule.CaptureSaveTimeout < os.clock() - Value.deadline then
						Entry1[i] = nil
					end
				end
				Entry1[p3] = Data
			end
		end
		assert(Entry2, "wait is set above")
		while Entry2.isKnownInTime == nil and (not Flag and os.clock() < Entry2.deadline) do
			task.wait()
		end
		if Entry2.isKnownInTime == nil then
			Entry2.isKnownInTime = type(Key:getState()[ConstantsModule.RoduxKey].MomentsEligibility.byUniverseId[p1]) == "boolean"
		end
		return Entry2.isKnownInTime == true
	end
end