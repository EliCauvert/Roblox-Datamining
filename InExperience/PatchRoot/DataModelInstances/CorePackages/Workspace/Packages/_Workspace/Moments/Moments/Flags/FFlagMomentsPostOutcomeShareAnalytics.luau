local Parent = script:FindFirstAncestor("Moments").Parent

return game:DefineFastFlag("MomentsPostOutcomeShareAnalytics", false) and require(Parent.SharedFlags).FFlagMomentsPostFeedbackShare