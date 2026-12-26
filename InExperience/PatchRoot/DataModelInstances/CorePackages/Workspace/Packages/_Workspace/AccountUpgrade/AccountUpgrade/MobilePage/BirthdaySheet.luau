-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ReactModule = require(script:FindFirstAncestor("AccountUpgrade").Parent.React)
local BirthdaySheetViewModule = require(script.Parent.BirthdaySheetView)
local UseBirthdaySheetViewModelModule = require(script.Parent.useBirthdaySheetViewModel)

local function OpenSheet(p1)
	-- upvalues: UseBirthdaySheetViewModelModule (copy), ReactModule (copy), BirthdaySheetViewModule (copy)
	return ReactModule.createElement(BirthdaySheetViewModule, (UseBirthdaySheetViewModelModule(p1)))
end

return function(p1)
	-- upvalues: ReactModule (copy), OpenSheet (copy)
	if p1.isOpen then
		return ReactModule.createElement(OpenSheet, p1)
	else
		return nil
	end
end