-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local FundedErrorDialogViewModule = require(script.Parent.FundedErrorDialogView)
local UseFundedErrorDialogViewModelModule = require(script.Parent.useFundedErrorDialogViewModel)

return function(p1)
	-- upvalues: UseFundedErrorDialogViewModelModule (copy), ReactModule (copy), FundedErrorDialogViewModule (copy)
	return ReactModule.createElement(FundedErrorDialogViewModule, (UseFundedErrorDialogViewModelModule(p1)))
end