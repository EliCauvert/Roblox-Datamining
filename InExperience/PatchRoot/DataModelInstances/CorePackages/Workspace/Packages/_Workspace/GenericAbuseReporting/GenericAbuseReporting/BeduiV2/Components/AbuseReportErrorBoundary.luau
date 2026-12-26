-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local ReactModule = require(GenericAbuseReporting.Parent.React)
local ForwardErrorToScriptContextModule = require(GenericAbuseReporting.BeduiV2.Analytics.forwardErrorToScriptContext)
local AbuseReportErrorBoundary = ReactModule.Component:extend("AbuseReportErrorBoundary")

function AbuseReportErrorBoundary:getDerivedStateFromError()
	return { hasError = true }
end

function AbuseReportErrorBoundary.init(p1)
	p1.state = { hasError = false }
end

function AbuseReportErrorBoundary.componentDidCatch(p1, p2, p3)
	-- upvalues: ForwardErrorToScriptContextModule (copy)
	local OnErrorFunction: (any, any) -> () = p1.props.onError
	
	if OnErrorFunction then
		OnErrorFunction(p2, p3)
	end
	ForwardErrorToScriptContextModule(p2, p3 and p3.componentStack or nil)
end

function AbuseReportErrorBoundary.render(p1)
	local Props = p1.props
	
	return if p1.state.hasError then Props.fallback else Props.children
end

return AbuseReportErrorBoundary