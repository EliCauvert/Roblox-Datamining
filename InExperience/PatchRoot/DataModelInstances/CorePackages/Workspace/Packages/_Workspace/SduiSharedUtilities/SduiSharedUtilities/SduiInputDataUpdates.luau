-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local GetSduiApiStoreModule = require(script:FindFirstAncestor("SduiSharedUtilities").getSduiApiStore)

return {
	findInputData = function(p1, Callback)
		-- upvalues: GetSduiApiStoreModule (copy)
		local v1 = nil
		GetSduiApiStoreModule().forEachInputData(p1, function(_, p2): boolean
			-- upvalues: Callback (copy), v1 (ref)
			if Callback(p2) then
				v1 = p2
				
				return true
			else
				return false
			end
		end)
		
		return v1
	end,
	updateInputDataField = function(p1, Callback1, p2, Callback): boolean
		-- upvalues: GetSduiApiStoreModule (copy)
		local SduiApiStoreModule = GetSduiApiStoreModule()
		local SetInputDataFieldResult = false
		SduiApiStoreModule.forEachInputData(p1, function(p3, p4): boolean
			-- upvalues: Callback1 (copy), p2 (copy), SetInputDataFieldResult (ref), SduiApiStoreModule (copy), p1 (copy), Callback (copy)
			if not Callback1(p4) then
				return false
			end
			local v1 = p4[p2]
			
			if v1 ~= nil then
				SetInputDataFieldResult = SduiApiStoreModule.setInputDataField(p1, p3, p2, Callback(v1))
			end
			return true
		end)
		
		return SetInputDataFieldResult
	end
}