local Parent = script:FindFirstAncestor("AppShell").Parent
local SelectionModule = require(Parent.AppFocus.Selection)
local SignalsModule = require(Parent.Signals)
local IsInsideFunction = SelectionModule.isInside
local FirstSelectableFunction = SelectionModule.firstSelectable

local function noHoldChange(_) end

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy), IsInsideFunction (copy), noHoldChange (copy), FirstSelectableFunction (copy)
		local Layout = p1.layout
		local Frames = p1.frames
		local Manager = p1.manager
		local InputStore = p1.inputStore
		local OpenScopeResult = nil
		local v1 = nil
		local Flag = false
		
		local function openCompanionScope(Root)
			-- upvalues: v1 (ref), OpenScopeResult (ref), Manager (copy), Flag (ref), p1 (copy), openCompanionScope (copy)
			v1 = Root
			OpenScopeResult = Manager.openScope({
				autoFocus = false,
				root = Root,
				onBack = function()
					-- upvalues: Flag (upval), p1 (upval), OpenScopeResult (upval), openCompanionScope (upval), Root (copy)
					return function()
						-- upvalues: Flag (upval), p1 (upval), OpenScopeResult (upval), openCompanionScope (upval), Root (upval)
						if not Flag then
							return p1.back()
						end
						Flag = false
						local OpenScopeResult1 = OpenScopeResult
						
						if OpenScopeResult1 ~= nil then
							OpenScopeResult1.close()
							openCompanionScope(Root)
						end
						return true
					end
				end
			})
		end
		
		local function _()
			-- upvalues: OpenScopeResult (ref), v1 (ref)
			local OpenScopeResult1 = OpenScopeResult
			
			if OpenScopeResult1 ~= nil then
				OpenScopeResult = nil
				v1 = nil
				OpenScopeResult1.close()
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: IsInsideFunction (upval), Manager (copy), Frames (copy), Flag (ref)
			if not IsInsideFunction(Manager.getSelection(p2), Frames.companion(p2)) then
				Flag = false
			end
		end)
		local Effect1 = SignalsModule.createEffect(function(p2)
			-- upvalues: Frames (copy), v1 (ref), OpenScopeResult (ref), openCompanionScope (copy)
			local CompanionResult = Frames.companion(p2)
			
			if CompanionResult ~= v1 then
				local OpenScopeResult1 = OpenScopeResult
				
				if OpenScopeResult1 ~= nil then
					OpenScopeResult = nil
					v1 = nil
					OpenScopeResult1.close()
				end
				if CompanionResult ~= nil then
					openCompanionScope(CompanionResult)
				end
			end
		end)
		local HoldKeyResult = Manager.holdKey({
			action = "HoldToEnterOverlay",
			enabled = function(p2): boolean
				-- upvalues: Frames (copy), InputStore (copy), Layout (copy), IsInsideFunction (upval), Manager (copy)
				local CompanionResult = Frames.companion(p2)
				
				return InputStore.getPreferredInput(p2) == "Directional" and (Layout.companionHoldAvailable(p2) and (CompanionResult ~= nil and not IsInsideFunction(Manager.getSelection(p2), CompanionResult)))
			end,
			onHoldChanged = noHoldChange,
			onComplete = function()
				-- upvalues: v1 (ref), OpenScopeResult (ref), openCompanionScope (copy), FirstSelectableFunction (upval), Flag (ref)
				local Root = v1
				
				if Root ~= nil and OpenScopeResult ~= nil then
					local OpenScopeResult1 = OpenScopeResult
					
					if OpenScopeResult1 ~= nil then
						OpenScopeResult = nil
						v1 = nil
						OpenScopeResult1.close()
					end
					openCompanionScope(Root)
					OpenScopeResult.focus(FirstSelectableFunction(Root) or Root)
					Flag = true
				end
			end
		})
		
		return function()
			-- upvalues: HoldKeyResult (copy), Effect1 (copy), Effect (copy), OpenScopeResult (ref), v1 (ref)
			HoldKeyResult()
			Effect1()
			Effect()
			local OpenScopeResult1 = OpenScopeResult
			
			if OpenScopeResult1 ~= nil then
				OpenScopeResult = nil
				v1 = nil
				OpenScopeResult1.close()
			end
		end
	end
}