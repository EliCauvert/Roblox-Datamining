local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
		local Url = p1.url
		
		if typeof(Url) ~= "string" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "url",
				name = SduiActionTypeModule.Link,
				message = `Invalid or missing url: {Url}`
			}, p2.appPage)
			
			return
		end
	end
}