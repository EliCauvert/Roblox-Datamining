local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local IsInsideFunction = require(Parent.AppFocus.Selection).isInside

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy), IsInsideFunction (copy)
		local Shell = p1.shell
		local Frames = p1.frames
		local Manager = p1.manager
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Shell (copy), Frames (copy), p1 (copy), Manager (copy)
			local OpenKeyResult = Shell.tethered.openKey(p2)
			local TetheredResultEntry = if OpenKeyResult == nil then nil else Frames.tethered(p2)[OpenKeyResult]
			local OpenTethered = p1.openTethered
			
			if OpenTethered ~= nil and (OpenTethered.key ~= OpenKeyResult or OpenTethered.frame ~= TetheredResultEntry) then
				p1.openTethered = nil
				OpenTethered.scope.close()
			end
			if OpenKeyResult ~= nil and TetheredResultEntry ~= nil and p1.openTethered == nil then
				p1.openTethered = {
					key = OpenKeyResult,
					frame = TetheredResultEntry,
					scope = Manager.openScope({
						isModal = true,
						autoFocus = true,
						root = TetheredResultEntry,
						onBack = function()
							-- upvalues: p1 (upval)
							return p1.back
						end
					})
				}
			end
		end)
		local v1 = nil
		local Flag = false
		local Effect1 = SignalsModule.createEffect(function(p2)
			-- upvalues: Shell (copy), Frames (copy), Manager (copy), v1 (ref), Flag (ref), IsInsideFunction (upval)
			local OpenKeyResult = Shell.tethered.openKey(p2)
			local TetheredResultEntry = if OpenKeyResult == nil then nil else Frames.tethered(p2)[OpenKeyResult]
			local Selection = Manager.getSelection(p2)
			
			if OpenKeyResult ~= v1 then
				v1 = OpenKeyResult
				Flag = false
			end
			if OpenKeyResult == nil or TetheredResultEntry == nil then return end
			if IsInsideFunction(Selection, TetheredResultEntry) then
				Flag = true
				
				return
			end
			if Flag then
				Flag = false
				Shell.tethered.close(OpenKeyResult)
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), Effect1 (copy), p1 (copy)
			Effect()
			Effect1()
			local OpenTethered = p1.openTethered
			
			if OpenTethered ~= nil then
				OpenTethered.scope.close()
				p1.openTethered = nil
			end
		end
	end
}