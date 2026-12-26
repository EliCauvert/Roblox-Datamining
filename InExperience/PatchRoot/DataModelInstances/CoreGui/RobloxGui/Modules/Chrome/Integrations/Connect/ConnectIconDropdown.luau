-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ServiceModule = require(script:FindFirstAncestor("Chrome").Service)
local IntegrationIds = require(game:GetService("CorePackages").Workspace.Packages.InExperienceSideSheet).Constants.IntegrationIds
local RegisterConnectIntegrationModule = require(script.Parent.registerConnectIntegration)

return if require(script.Parent.isConnectDropdownEnabled)() then RegisterConnectIntegrationModule(IntegrationIds.ConnectDropdown, ServiceModule.AvailabilitySignal.Available) else nil