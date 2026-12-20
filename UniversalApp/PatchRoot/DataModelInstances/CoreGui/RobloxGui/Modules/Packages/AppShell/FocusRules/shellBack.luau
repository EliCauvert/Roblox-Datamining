local SelectionModule = require(script:FindFirstAncestor("AppShell").Parent.AppFocus.Selection)

return {
	start = function(p1)
		-- upvalues: SelectionModule (copy)
		local Shell = p1.shell
		local Frames = p1.frames
		local Manager = p1.manager
		
		local function navigationBarStep(): boolean
			-- upvalues: Frames (copy), p1 (copy), SelectionModule (upval), Manager (copy)
			local NavigationBarResult = Frames.navigationBar(false)
			local ShellScope = p1.shellScope
			local InputStore = p1.inputStore
			
			if (InputStore.getPreferredInput(false) == "Directional" or InputStore.getLastInputMode(false) == "Focus") and p1.navigationBarShown(false) and NavigationBarResult ~= nil and ShellScope ~= nil and not SelectionModule.isInside(Manager.getSelection(false), NavigationBarResult) then
				ShellScope.focus(NavigationBarResult)
				
				return true
			else
				return false
			end
		end
		
		function p1.back()
			-- upvalues: Shell (copy), navigationBarStep (copy)
			return Shell.runShellBack(navigationBarStep)
		end
		
		return function() end
	end
}