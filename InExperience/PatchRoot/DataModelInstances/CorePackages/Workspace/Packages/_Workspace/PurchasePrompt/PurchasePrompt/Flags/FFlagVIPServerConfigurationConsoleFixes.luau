local Parent = script:FindFirstAncestor("PurchasePrompt").Parent

return game:DefineFastFlag("VIPServerConfigurationConsoleFixes", false) and require(Parent.SharedFlags).FFlagUseAnimateScrollViewToSelectionHelper