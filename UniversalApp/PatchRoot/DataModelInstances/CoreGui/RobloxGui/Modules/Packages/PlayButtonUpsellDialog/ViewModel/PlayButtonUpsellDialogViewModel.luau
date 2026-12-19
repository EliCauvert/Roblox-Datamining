local Parent = script:FindFirstAncestor("PlayButtonUpsellDialog").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local ExtractAndStyleRichTextLinksModule = require(script.Parent.extractAndStyleRichTextLinks)

return function(p1)
	-- upvalues: SignalsModule (copy), ExtractAndStyleRichTextLinksModule (copy), GetRuntimeHostFunction (copy), Parent (copy)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: ExtractAndStyleRichTextLinksModule (upval), p1 (copy)
		local ExtractAndStyleRichTextLinksModuleResult, ExtractAndStyleRichTextLinksModuleResult2 = ExtractAndStyleRichTextLinksModule(p1.routeParameters(p2).bodyText)
		
		return {
			link = ExtractAndStyleRichTextLinksModuleResult[1],
			styledText = ExtractAndStyleRichTextLinksModuleResult2
		}
	end)
	
	local function close()
		-- upvalues: GetRuntimeHostFunction (upval)
		GetRuntimeHostFunction().navigation.goBack()
	end
	
	local function onActionActivated()
		-- upvalues: Parent (upval), GetRuntimeHostFunction (upval)
		require(Parent.GamePlayButton.Generated.StateStores.LauncherStateStore).get().answer("action")
		GetRuntimeHostFunction().navigation.goBack()
	end
	
	return {
		titleText = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			return p1.routeParameters(p2).titleText
		end),
		bodyText = SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy)
			return Computed(p2).styledText
		end),
		hasLink = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Computed (copy)
			return Computed(p2).link ~= nil
		end),
		actions = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), close (copy), onActionActivated (copy)
			local RouteParametersResult = p1.routeParameters(p2)
			
			return {
				{
					variant = "Standard",
					text = RouteParametersResult.secondaryActionText,
					onActivated = close
				},
				{
					variant = "Emphasis",
					text = RouteParametersResult.actionButtonText,
					onActivated = onActionActivated
				}
			}
		end),
		onActionActivated = onActionActivated,
		onCancelActivated = close,
		onLinkActivated = function()
			-- upvalues: Computed (copy), GetRuntimeHostFunction (upval), Parent (upval)
			if Computed(false).link ~= nil then
				GetRuntimeHostFunction().navigation.goBack()
				require(Parent.GamePlayButton.stubSurfaces).open("LeaveRobloxAlert")
				
				return
			end
		end
	}
end