-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local AddRawValueMethodToEnumModule: (any, any) -> () = require(Parent.Utility.addRawValueMethodToEnum)
local EnumerateModule = require(Parent1.enumerate)
local Config = {
	None = "None",
	Loading = "Loading",
	BuyRobux = "BuyRobux",
	PurchaseWarning = "PurchaseWarning",
	RobuxPurchasePending = "RobuxPurchasePending",
	RobuxGrantPending = "RobuxGrantPending",
	Error = "Error",
	Succeed = "Succeed",
	PurchaseVPC = "PurchaseVPC"
}
local EnumerateModuleResult = EnumerateModule(script.Name, Config)
AddRawValueMethodToEnumModule(EnumerateModuleResult, Config)

return EnumerateModuleResult