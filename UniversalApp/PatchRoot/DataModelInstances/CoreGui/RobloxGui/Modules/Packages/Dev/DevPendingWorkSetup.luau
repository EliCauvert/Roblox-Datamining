local ReactRobloxModule = require(game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox)
local List = {}

for _, value in { "createRoot", "createLegacyRoot", "createBlockingRoot" } do
	local Callback = ReactRobloxModule[value]
	
	if Callback then
		ReactRobloxModule[value] = function(...)
			-- upvalues: Callback (copy), List (copy)
			local CallbackResult = Callback(...)
			local config = {
				mounted = true,
				trace = table.concat(table.move(string.split(debug.traceback("created at", 2), "\n"), 1, 3, 1, {}), "\n")
			}
			table.insert(List, config)
			local UnmountFunction = CallbackResult.unmount
			
			function CallbackResult.unmount(...)
				-- upvalues: config (copy), UnmountFunction (copy)
				config.mounted = false
				
				return UnmountFunction(...)
			end
			
			return CallbackResult
		end
	end
end
function shared.reactRootsSince(p1: number)
	-- upvalues: List (copy)
	return table.move(List, p1 + 1, #List, 1, {})
end