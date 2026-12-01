local maxBag = NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_TOTAL_EQUIPPED_BAG_SLOTS
local lowestItem = nil 

for bag = 0, maxBag do
    local numSlots = C_Container.GetContainerNumSlots(bag)
    for slot = 1, numSlots do
        local info = C_Container.GetContainerItemInfo(bag, slot)
        if info and info.hyperlink then
            local sellPrice = select(11, C_Item.GetItemInfo(info.hyperlink))
            if sellPrice and sellPrice > 0 then
                local value = sellPrice * info.stackCount
                if not lowestItem or value < lowestItem.value then
                    lowestItem = {
                        bag = bag,
                        slot = slot,
                        link = info.hyperlink,
                        count = info.stackCount,
                        value = value
                    }
                end
            end
        end
    end
end

if lowestItem then
    print (string.format("Lowest stack value: %s x%d (%s) at [%d] [%d]",
        lowestItem.link,
        lowestItem.count,
        C_CurrencyInfo.GetCoinTextureString(lowestItem.value),
        lowestItem.bag,
        lowestItem.slot
    ))
else
    print("No vendorable items found.")
end
