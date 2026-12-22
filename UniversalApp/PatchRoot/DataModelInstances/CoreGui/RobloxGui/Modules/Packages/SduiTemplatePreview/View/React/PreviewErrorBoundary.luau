local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local Text = FoundationModule.Text
local View = FoundationModule.View
local PreviewErrorBoundary = TypedReactModule.Component:extend("PreviewErrorBoundary")

function PreviewErrorBoundary.init(p1)
	p1.state = { message = nil }
end

function PreviewErrorBoundary.getDerivedStateFromError(p1)
	return { message = tostring(p1) }
end

function PreviewErrorBoundary.componentDidCatch(p1, p2, p3)
	p1.props.onCaught(`{tostring(p2)}\n{p3.componentStack or ""}`)
end

function PreviewErrorBoundary.render(p1)
	-- upvalues: TypedReactModule (copy), View (copy), Text (copy)
	local Props = p1.props
	local State = p1.state
	
	return if State.message == nil then Props.children else TypedReactModule.createElement(View, { tag = "col gap-small padding-large size-full-0 auto-y" }, {
		Title = TypedReactModule.createElement(Text, {
			Text = "Preview render failed",
			tag = "size-full-0 auto-y text-title-small text-align-x-left content-system-alert",
			LayoutOrder = 1
		}),
		Message = TypedReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
			LayoutOrder = 2,
			Text = State.message
		})
	})
end

return PreviewErrorBoundary