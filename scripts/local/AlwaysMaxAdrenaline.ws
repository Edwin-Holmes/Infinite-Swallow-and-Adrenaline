@wrapMethod (W3PlayerAbilityManager) function OnFocusChanged() { // Need to find similar event hook
    var points: float = thePlayer.GetStat(BCS_Focus);
    
    if (points < 3)
	{
		thePlayer.ForceSetStat(BCS_Focus, 3);
	}

    wrappedMethod();
}