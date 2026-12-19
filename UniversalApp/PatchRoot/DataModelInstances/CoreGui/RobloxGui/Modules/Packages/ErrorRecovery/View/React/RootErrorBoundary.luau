local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local GetErrorRecoveryModule = require(Parent.ErrorRecovery.getErrorRecovery)
local RootErrorBoundary = require(Parent.TypedReact.TypedReact).Component:extend("RootErrorBoundary")

function RootErrorBoundary.init(p1)
	p1.state = { hasError = false }
end

function RootErrorBoundary:getDerivedStateFromError()
	return { hasError = true }
end

function RootErrorBoundary:componentDidCatch(p1, p2)
	-- upvalues: GetErrorRecoveryModule (copy)
	GetErrorRecoveryModule().rootCaught(p1, p2.componentStack)
end

function RootErrorBoundary:componentDidMount()
	-- upvalues: GetErrorRecoveryModule (copy)
	GetErrorRecoveryModule().rootMounted()
end

function RootErrorBoundary:componentWillUnmount()
	-- upvalues: GetErrorRecoveryModule (copy)
	GetErrorRecoveryModule().rootUnmounted()
end

function RootErrorBoundary.render(p1)
	return if p1.state.hasError then nil else p1.props.children
end

return RootErrorBoundary