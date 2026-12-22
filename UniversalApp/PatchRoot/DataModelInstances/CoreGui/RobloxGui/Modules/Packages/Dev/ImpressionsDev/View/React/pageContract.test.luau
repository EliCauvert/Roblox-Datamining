local Parent = script:FindFirstAncestor("ImpressionsDev").Parent.Parent
require(Parent.Dev.ImpressionsDev.View.React.pageContract)(require(Parent.Dev.JestGlobals), {
	package = "ImpressionsDev",
	component = "ContractProbe",
	page = "probe:response",
	dataVersion = "input",
	modes = { "scroll", "list" }
}, function(_)
	local List = {
		{
			surface = "ImpressionsDev.ContractProbe",
			indexes = { 1, 2 }
		},
		{
			surface = "ImpressionsDev.ContractProbe#second",
			indexes = { 1 }
		}
	}
	
	return {
		sent = function()
			-- upvalues: List (copy)
			return List
		end,
		swapData = function()
			-- upvalues: List (copy)
			table.insert(List, {
				surface = "ImpressionsDev.ContractProbe",
				indexes = { 1, 2 }
			})
			table.insert(List, {
				surface = "ImpressionsDev.ContractProbe#second",
				indexes = { 1 }
			})
		end
	}
end)