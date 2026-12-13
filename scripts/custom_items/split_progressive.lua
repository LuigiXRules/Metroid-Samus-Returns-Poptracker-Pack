require("custom_items.custom_item")

-- Not really made to be put on the tracker in this state, this just exists to
-- enable each item as it comes
local ProgressiveItem = CustomItem:extend()

function ProgressiveItem:init(name, code, stages)
    self:createItem(name)
    self.code = code
    self.stages = {}
    for _, code in ipairs(stages) do
        local obj = Tracker:FindObjectForCode(code)
        if obj then
            table.insert(self.stages, obj)
        end
    end
end

function ProgressiveItem:canProvideCode(code)
    return code == self.code
end

function ProgressiveItem:nextItem()
    for _, item in ipairs(self.stages) do
        if item and not item.Active then
            item.Active = true
            return
        end
    end
end

ProgressiveSuit = ProgressiveItem("Progressive Suit", "progressivesuit", {"variasuit", "gravitysuit"})
ProgressiveBeam = ProgressiveItem("Progressive Beam", "progressivebeam", {"wavebeam", "spazerbeam", "plasmabeam"})
