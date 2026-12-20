local Parent = script:FindFirstAncestor("AppShell").Parent
local BindAppEventHandlersModule = require(Parent.AppFocus.bindAppEventHandlers)
local SignalsModule = require(Parent.Signals)

local function noSearchBar(_)
	return nil
end

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy), BindAppEventHandlersModule (copy), noSearchBar (copy)
		local Frames = p1.frames
		local Manager = p1.manager
		
		local function v6() end
		
		local function _()
			-- upvalues: v6 (ref), p1 (copy)
			v6()
			
			v6 = function() end
			
			local ShellScope = p1.shellScope
			
			if ShellScope ~= nil then
				ShellScope.close()
				p1.shellScope = nil
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Frames (copy), v6 (ref), p1 (copy), Manager (copy), BindAppEventHandlersModule (upval), noSearchBar (upval)
			local RootResult = Frames.root(p2)
			v6()
			
			v6 = function() end
			
			local ShellScope = p1.shellScope
			
			if ShellScope ~= nil then
				ShellScope.close()
				p1.shellScope = nil
			end
			if RootResult ~= nil then
				p1.shellScope = Manager.openScope({
					autoFocus = true,
					root = RootResult,
					targets = p1.targets,
					onBack = function()
						-- upvalues: p1 (upval)
						return p1.back
					end
				})
				v6 = BindAppEventHandlersModule({
					manager = Manager,
					root = RootResult,
					searchBar = noSearchBar
				})
				
				return
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), v6 (ref), p1 (copy)
			Effect()
			v6()
			
			v6 = function() end
			
			local ShellScope = p1.shellScope
			
			if ShellScope ~= nil then
				ShellScope.close()
				p1.shellScope = nil
			end
		end
	end
}