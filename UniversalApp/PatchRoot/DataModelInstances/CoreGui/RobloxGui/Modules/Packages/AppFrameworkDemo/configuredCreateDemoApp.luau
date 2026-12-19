local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local DemoSessionModule = require(Parent.RobloxAppHost.demoSession)
local CreateDemoAppModule = require(script.Parent.createDemoApp)
local OpenItemsModule = require(Parent.OpenItems.OpenItems)
DemoSessionModule.setGroups(require(script.Parent.demoGroups).build(require(Parent.DevPages.DevPages), require(Parent.DevPages.DevPagesRoot).create(), OpenItemsModule.pages, "DemoList"))
DemoSessionModule.setTemplateWide(OpenItemsModule.templateWide)

return CreateDemoAppModule