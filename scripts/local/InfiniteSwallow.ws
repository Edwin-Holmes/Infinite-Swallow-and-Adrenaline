@wrapMethod (W3PlayerWitcher) function DrinkPreparedPotion( slotid : EEquipmentSlots, optional itemId : SItemUniqueId ) {
    var item: SItemUniqueId;
    
    if(itemId != GetInvalidUniqueId())
			item = itemId; 
		else 
			item = itemSlots[slotid];

    if (inv.SingletonItemGetAmmo(item) == 0 && (inv.GetItemName(item) != 'Swallow 1' && inv.GetItemName(item) != 'Swallow 2' && inv.GetItemName(item) != 'Swallow 3'))  // Bypass ammo check for Swallow
		return;
    
    wrappedMethod(slotid, itemId);
}