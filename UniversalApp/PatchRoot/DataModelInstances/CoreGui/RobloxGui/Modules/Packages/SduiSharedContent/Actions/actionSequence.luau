local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, p3, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), GetSduiParseHelpersFunction (copy)
		local Actions = p1.actions
		
		if typeof(Actions) ~= "table" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "actions",
				name = SduiActionTypeModule.ActionSequence,
				message = `Invalid actionParam: actions is {typeof(Actions)}`
			}, p2.appPage)
			
			return
		end
		local v1 = 0
		
		for action in Actions do
			if typeof(action) == "number" and v1 < action then
				v1 = action
			end
		end
		for i = 1, v1 do
			local Action = Actions[i]
			
			if Action ~= nil then
				if typeof(Action) == "function" then
					local Success, Result = pcall(Action, nil, p3, nil)
					
					if not Success then
						p2.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
							name = SduiActionTypeModule.ActionSequence,
							message = `Child action at index {i} failed: {GetSduiParseHelpersFunction().stringifyValue(Result)}`
						}, p2.appPage)
					end
				else
					p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
						propName = "actions",
						name = SduiActionTypeModule.ActionSequence,
						message = `Child action at index {i} is not callable: {typeof(Action)}`
					}, p2.appPage)
				end
			end
		end
	end
}