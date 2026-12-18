local ReactModule = require(script:FindFirstAncestor("BuildUI").Parent.React)
local ChatHostContextModule = require(script.Parent.ChatHostContext)
local _ = require(script.Parent.types)
local t = {}

return {
	ChatHostProvider = function(p1)
		-- upvalues: ReactModule (copy), t (copy), ChatHostContextModule (copy)
		return ReactModule.createElement(ChatHostContextModule.Provider, {
			value = ReactModule.useMemo(function()
				-- upvalues: p1 (copy), t (upval)
				local Host = p1.host
				
				return {
					store = Host.store,
					application = Host.application,
					localToolHandlers = Host.localToolHandlers or t,
					prepareSend = Host.prepareSend,
					draftStorage = Host.draftStorage,
					selectionSource = Host.selectionSource,
					attachmentHost = Host.attachmentHost
				}
			end, { p1.host })
		}, p1.children)
	end,
	resolveChatHost = function(p1)
		-- upvalues: t (copy)
		return {
			store = p1.store,
			application = p1.application,
			localToolHandlers = p1.localToolHandlers or t,
			prepareSend = p1.prepareSend,
			draftStorage = p1.draftStorage,
			selectionSource = p1.selectionSource,
			attachmentHost = p1.attachmentHost
		}
	end
}