local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy)
		local Shell = p1.shell
		local Manager = p1.manager
		local InputStore = p1.inputStore
		
		local function rootStackIndex(p2): number
			-- upvalues: Shell (copy)
			local Total = 1
			
			for _, value in Shell.state.contexts(p2) do
				Total += if value.entryType == "contextual" then #value.pageStack else #value.pageStack - 1
			end
			return Total
		end
		
		local v1 = nil
		local Key = nil
		
		return SignalsModule.createEffect(function(p3)
			-- upvalues: rootStackIndex (copy), Shell (copy), InputStore (copy), v1 (ref), Key (ref), Manager (copy), p1 (copy)
			local RootStackIndexResult = rootStackIndex(p3)
			local Key1 = Shell.active(p3).regions.content.key
			local IsFocus = InputStore.getLastInputMode(p3) == "Focus"
			
			if v1 == nil then
				v1 = RootStackIndexResult
				Key = Key1
				
				return
			end
			local IsRootStackIndexResultAbove = v1 < RootStackIndexResult
			local IsNotKeyMatch = Key1 ~= Key
			Key = Key1
			v1 = RootStackIndexResult
			
			if IsNotKeyMatch then
				Manager.cancelFocusRequest()
			end
			if IsFocus and (IsRootStackIndexResultAbove or IsNotKeyMatch) then
				if IsRootStackIndexResultAbove then
					p1.syncTransients(false)
				end
				local ShellScope = p1.shellScope
				
				if ShellScope ~= nil then
					ShellScope.focus()
				end
			end
		end)
	end
}