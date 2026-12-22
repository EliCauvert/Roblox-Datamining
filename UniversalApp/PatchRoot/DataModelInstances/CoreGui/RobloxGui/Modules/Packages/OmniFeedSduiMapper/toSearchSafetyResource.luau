local _ = script:FindFirstAncestor("OmniFeedSduiMapper").Parent

return function(p1)
	local SafetyResource = p1.safetyResource
	
	if typeof(SafetyResource) == "table" then
		local ModerationCategory = SafetyResource.moderationCategory
		local TextFilterRequestId = SafetyResource.textFilterRequestId
		
		return if typeof(ModerationCategory) == "string" and ModerationCategory ~= "" and typeof(TextFilterRequestId) == "string" and TextFilterRequestId ~= "" then {
			moderationCategory = ModerationCategory,
			textFilterRequestId = TextFilterRequestId
		} else nil
	else
		return nil
	end
end