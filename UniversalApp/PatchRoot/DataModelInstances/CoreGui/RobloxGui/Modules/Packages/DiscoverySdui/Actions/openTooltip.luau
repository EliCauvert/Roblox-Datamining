local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local ToggleModule = require(Parent.Tooltip.toggle)

return {
	handle = function(p1, _, _, Gui, _)
		-- upvalues: ReportShellErrorModule (copy), ToggleModule (copy)
		if Gui == nil or typeof(Gui) ~= "Instance" or not Gui:IsA("GuiBase2d") then
			ReportShellErrorModule("OpenTooltip: no GuiBase2d guiObject to anchor the tooltip on", { source = "OpenTooltip" })
			
			return
		end
		if not ToggleModule(Gui, {
			title = p1.tooltipTitle or "",
			text = p1.tooltipInfoText or ""
		}) then
			ReportShellErrorModule("OpenTooltip: no Tooltip owns the guiObject", { source = "OpenTooltip" })
		end
	end
}