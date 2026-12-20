local Parent = script:FindFirstAncestor("AppSdui").Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local SignalsModule = require(Parent.Signals)
local SduiDataBindingResponsiveFieldName = require(script.Parent.ResponsiveFieldNames).SduiDataBindingResponsiveFieldName

return function(p1, p2)
	-- upvalues: SignalsModule (copy), GetCompositionLayoutModule (copy), SduiDataBindingResponsiveFieldName (copy)
	local Computed = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: p1 (copy)
		local ViewportSize = p1.getDisplayStore().getViewportSize(p3)
		
		return ViewportSize.X < ViewportSize.Y
	end)
	local Computed1 = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: p1 (copy), p2 (copy), GetCompositionLayoutModule (upval)
		local ViewportSize = p1.getDisplayStore().getViewportSize(p3)
		local PreferredInput = p2.getPreferredInput(p3)
		local IsXBelow = ViewportSize.X < ViewportSize.Y
		
		return p1.getDisplayStore().getDesignSpaceViewportWidth(p3) <= GetCompositionLayoutModule().values.compactMaxWidth and (IsXBelow and PreferredInput == "Touch")
	end)
	local Computed2 = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: p2 (copy)
		return p2.getLastInput(p3) == "Directional"
	end)
	
	return table.freeze({
		kind = "client",
		read = function(Entry, p3)
			-- upvalues: SduiDataBindingResponsiveFieldName (upval), p1 (copy), Computed (copy), p2 (copy), Computed1 (copy), Computed2 (copy)
			if #Entry == 2 then
				local Entry1 = Entry[2]
				
				return if Entry1 == SduiDataBindingResponsiveFieldName.screenWidth then p1.getDisplayStore().getViewportSize(p3).X elseif Entry1 == SduiDataBindingResponsiveFieldName.screenHeight then p1.getDisplayStore().getViewportSize(p3).Y elseif Entry1 == SduiDataBindingResponsiveFieldName.isPortrait then Computed(p3) elseif Entry1 == SduiDataBindingResponsiveFieldName.isSpatial then p2.getUsesSpatialLayout(p3) elseif Entry1 == SduiDataBindingResponsiveFieldName.lastInput then p2.getLastInput(p3) elseif Entry1 == SduiDataBindingResponsiveFieldName.preferredInput then p2.getPreferredInput(p3) elseif Entry1 == SduiDataBindingResponsiveFieldName.isCompactTouch then Computed1(p3) elseif Entry1 == SduiDataBindingResponsiveFieldName.isDirectional then Computed2(p3) else nil
			else
				return nil
			end
		end
	})
end