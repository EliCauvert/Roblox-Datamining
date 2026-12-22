local _ = script:FindFirstAncestor("Squads").Parent

return {
	api = function(p1, _)
		local function _()
			-- upvalues: p1 (copy)
			local Metadata = p1.getMetadata(false)
			local ThirdPartyStatus = p1.getThirdPartyStatus(false)
			
			if Metadata ~= nil and ThirdPartyStatus ~= "Unknown" then
				p1.setIsChatEnabled(Metadata.isChatEnabled == true and ThirdPartyStatus == "NotRestricted")
				p1.setIsRetrieved(true)
			end
		end
		
		return {
			applyMetadata = function(p2)
				-- upvalues: p1 (copy)
				p1.setMetadata(p2)
				local Metadata = p1.getMetadata(false)
				local ThirdPartyStatus = p1.getThirdPartyStatus(false)
				
				if Metadata ~= nil and ThirdPartyStatus ~= "Unknown" then
					p1.setIsChatEnabled(Metadata.isChatEnabled == true and ThirdPartyStatus == "NotRestricted")
					p1.setIsRetrieved(true)
				end
			end,
			applyThirdPartyStatus = function(p2)
				-- upvalues: p1 (copy)
				p1.setThirdPartyStatus(p2)
				local Metadata = p1.getMetadata(false)
				local ThirdPartyStatus = p1.getThirdPartyStatus(false)
				
				if Metadata ~= nil and ThirdPartyStatus ~= "Unknown" then
					p1.setIsChatEnabled(Metadata.isChatEnabled == true and ThirdPartyStatus == "NotRestricted")
					p1.setIsRetrieved(true)
				end
			end
		}
	end
}