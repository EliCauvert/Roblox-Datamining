local ChromeExperimentsStateStoreModule = require(script:FindFirstAncestor("RobloxAppHost").Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)

local function _()
	-- upvalues: ChromeExperimentsStateStoreModule (copy)
	return ChromeExperimentsStateStoreModule.get()
end

return {
	splitPane = {
		noContent = {
			apply = function(p1)
				p1.shell.layoutMode.setSupportPaneMode("expanded")
			end
		},
		on = { apply = require(script.Parent.openSupportRoute) }
	},
	floatingBar = {
		debugOff = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsFloatingBarEnabled(true)
				ChromeExperimentsStateStoreModule.get().setIsFloatingBarEnabled(false)
			end
		},
		on = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsFloatingBarEnabled(true)
			end
		}
	},
	contained = {
		debugOff = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
				ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(false)
			end
		},
		on = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
			end
		}
	},
	railExpanded = {
		debugOff = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
				ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(true)
				ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(false)
				ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(false)
			end
		},
		on = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
				ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(true)
			end
		}
	},
	scrollAway = {
		debugOff = {
			policies = { AppIaScrollAwayEnabled = true },
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setScrollAwayOverride(false)
			end
		},
		policyOff = { policies = { AppIaScrollAwayEnabled = false } },
		on = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setScrollAwayOverride(true)
			end
		}
	},
	longNavNames = {
		debugOff = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(true)
				ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(false)
			end
		},
		on = {
			apply = function()
				-- upvalues: ChromeExperimentsStateStoreModule (copy)
				ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(true)
			end
		}
	}
}