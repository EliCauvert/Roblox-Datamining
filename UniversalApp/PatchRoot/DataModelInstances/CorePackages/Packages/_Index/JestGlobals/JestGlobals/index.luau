local Parent = script.Parent.Parent
local _ = require(Parent.JestEnvironment)
local _ = require(Parent.Expect)
local _ = require(Parent.JestTypes)
error("Do not import `JestGlobals` outside of the Jest 3 test environment.\nTip: Jest 2 uses a different pattern - check your Jest version.")

return {}