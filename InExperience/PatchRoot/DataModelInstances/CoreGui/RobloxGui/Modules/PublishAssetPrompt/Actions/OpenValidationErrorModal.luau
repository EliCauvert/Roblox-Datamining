return require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator(script.Name, function(ErrorMessage, IsTimeout)
	return { errorMessage = ErrorMessage, isTimeout = IsTimeout }
end)