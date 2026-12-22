local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local TraversalModule = require(Parent.AppFocus.traversal)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

return {
	start = function(p1)
		-- upvalues: TraversalModule (copy), SignalsModule (copy), TypedTutilsModule (copy)
		local Shell = p1.shell
		local Frames = p1.frames
		local Manager = p1.manager
		local DefaultTargetsFunction = p1.defaultTargets
		
		local function openTransientScope(Key, Root)
			-- upvalues: TraversalModule (upval), Manager (copy), DefaultTargetsFunction (copy), SignalsModule (upval), TypedTutilsModule (upval), p1 (copy)
			local RedirectOnEntryResult = TraversalModule.redirectOnEntry(Manager.service, Root, {
				targets = function()
					-- upvalues: DefaultTargetsFunction (upval), Key (copy), Root (copy)
					return DefaultTargetsFunction(false, Key, Root)
				end
			})
			local Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: DefaultTargetsFunction (upval), Key (copy), Root (copy)
				local DefaultTargetsResult = DefaultTargetsFunction(p2, Key, Root)
				table.insert(DefaultTargetsResult, Root)
				
				return DefaultTargetsResult
			end, TypedTutilsModule.shallowEqual)
			local OpenScopeResult = Manager.openScope({
				isModal = true,
				autoFocus = true,
				root = Root,
				targets = function(Enabled)
					-- upvalues: DefaultTargetsFunction (upval), Key (copy), Root (copy), Computed (copy)
					if Enabled == false or Enabled == nil then
						local DefaultTargetsResult = DefaultTargetsFunction(false, Key, Root)
						table.insert(DefaultTargetsResult, Root)
						
						return DefaultTargetsResult
					else
						return Computed(Enabled)
					end
				end,
				onBack = function()
					-- upvalues: p1 (upval)
					return p1.back
				end
			})
			
			return {
				focus = OpenScopeResult.focus,
				raise = OpenScopeResult.raise,
				close = function()
					-- upvalues: RedirectOnEntryResult (copy), OpenScopeResult (copy)
					RedirectOnEntryResult()
					OpenScopeResult.close()
				end
			}
		end
		
		local function syncScopes(List, p2): boolean
			-- upvalues: openTransientScope (copy)
			local Count = 0
			while Count < #List and (Count < #p2 and List[Count + 1].key == p2[Count + 1].key and List[Count + 1].frame == p2[Count + 1].frame) do
				Count += 1
			end
			for i = #List, Count + 1, -1 do
				List[i].scope.close()
				table.remove(List, i)
			end
			for i1 = Count + 1, #p2 do
				local v1 = p2[i1]
				table.insert(List, {
					key = v1.key,
					frame = v1.frame,
					scope = openTransientScope(v1.key, v1.frame)
				})
			end
			return Count < #p2
		end
		
		p1.syncScopes = syncScopes
		
		local function _()
			-- upvalues: p1 (copy)
			for _, value in p1.openApp do
				value.scope.raise()
			end
		end
		
		local OpenTransients = p1.openTransients
		
		local function syncTransients(p3)
			-- upvalues: Frames (copy), Shell (copy), syncScopes (copy), OpenTransients (copy), p1 (copy)
			local EntriesResult = Frames.entries(p3)
			local List = {}
			
			for _, transient in Shell.active(p3).context.transients do
				local EntriesResultEntry = EntriesResult[transient.key]
				
				if EntriesResultEntry == nil then break end
				table.insert(List, { key = transient.key, frame = EntriesResultEntry })
			end
			if syncScopes(OpenTransients, List) then
				for _, value in p1.openApp do
					value.scope.raise()
				end
			end
		end
		
		p1.syncTransients = syncTransients
		local Effect = SignalsModule.createEffect(syncTransients)
		
		return function()
			-- upvalues: Effect (copy), OpenTransients (copy)
			Effect()
			
			for i = #OpenTransients, 1, -1 do
				OpenTransients[i].scope.close()
			end
			table.clear(OpenTransients)
		end
	end
}