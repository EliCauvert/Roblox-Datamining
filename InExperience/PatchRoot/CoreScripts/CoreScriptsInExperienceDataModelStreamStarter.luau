-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local Success, Result = pcall(function()
	-- upvalues: CorePackages (copy)
	return require(CorePackages.Workspace.Packages.DataModelStreaming)
end)

if not Success or type(Result) ~= "table" then return end
local InitDataModelStreamWsClientFunction: (any) -> () = Result.initDataModelStreamWsClient

if type(InitDataModelStreamWsClientFunction) == "function" then
	InitDataModelStreamWsClientFunction("experience")
end