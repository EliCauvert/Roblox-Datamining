local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local GetErrorRecoveryModule = require(Parent.ErrorRecovery.getErrorRecovery)
local PageErrorBoundary = require(Parent.TypedReact.TypedReact).Component:extend("PageErrorBoundary")

function PageErrorBoundary.init(p1)
	p1.state = { hasError = false }
end

function PageErrorBoundary:getDerivedStateFromError()
	return { hasError = true }
end

function PageErrorBoundary.componentDidCatch(p1, p2, p3)
	-- upvalues: GetErrorRecoveryModule (copy)
	GetErrorRecoveryModule().pageCaught(p1.props.route, p2, p3.componentStack)
end

function PageErrorBoundary.render(p1)
	return if p1.state.hasError then nil else p1.props.children
end

return PageErrorBoundary