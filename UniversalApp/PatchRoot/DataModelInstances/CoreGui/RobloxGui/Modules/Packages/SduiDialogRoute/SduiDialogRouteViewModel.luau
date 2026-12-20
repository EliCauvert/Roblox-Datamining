local Parent = script:FindFirstAncestor("SduiDialogRoute").Parent
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local SduiDialogRoute = require(Parent.SduiFoundation.Generated.SduiFoundationSheetRoutes).SduiDialogRoute
local SduiContextRouteInfoModule = require(Parent.SduiBuilder.sduiContextRouteInfo)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SduiDialogRoute (copy), ReportShellErrorModule (copy), SduiContextRouteInfoModule (copy), SignalsModule (copy), ChildNodeFunction (copy)
	local EntryKey = p1.entryKey
	local PayloadOfResult = if EntryKey == nil then nil else SduiDialogRoute.payloadOf(EntryKey)
	
	if PayloadOfResult == nil then
		ReportShellErrorModule("SduiDialogRoute: opened with no payload", { source = "SduiDialogRoute" })
	end
	local Entry = p1.entry
	
	return {
		root = ChildNodeFunction(p1, (SignalsModule.createSignal(((function()
			-- upvalues: PayloadOfResult (copy), Entry (copy), SduiContextRouteInfoModule (upval)
			if PayloadOfResult == nil then
				return nil
			else
				local SduiContext = PayloadOfResult.sduiContext
				local RouteInfoOfResult = if Entry == nil then SduiContextRouteInfoModule.routeInfoOf(SduiContext) else SduiContextRouteInfoModule.routeInfoWithEntry(SduiContext, Entry)
				
				return {
					debugName = "SduiDialogRoute",
					config = PayloadOfResult.build(function()
						-- upvalues: RouteInfoOfResult (copy)
						return RouteInfoOfResult
					end),
					sduiContext = if Entry == nil then SduiContext else SduiContextRouteInfoModule.linkEntry(SduiContext, Entry)
				}
			end
		end)()))))
	}
end