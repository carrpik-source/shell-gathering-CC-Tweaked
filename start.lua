local MIN_FUEL = 100

local function checkFuel()
    if turtle.getFuelLevel() == "unlimited" then return true end
    
    if turtle.getFuelLevel() < MIN_FUEL then
        for slot = 1, 16 do
            turtle.select(slot)
            if turtle.refuel(1) then
                return true
            end
        end
        return false
    end
    return true
end

local function digAndMoveForward()
    while not turtle.forward() do
        if turtle.detect() then
            if not turtle.dig() then
                return false
            end
        else
            turtle.attack()
            sleep(0.5)
        end
    end
    return true
end

print("Starting autonomous 2-high tunnel mining...")

while true do
    if not checkFuel() then
        print("WARNING: Out of fuel! Put fuel in inventory.")
        sleep(5)
    else
        if not digAndMoveForward() then
            print("Unbreakable block detected. Stopping.")
            break
        end
        
        while turtle.detectUp() do
            if not turtle.digUp() then
                break
            end
            sleep(0.2)
        end
    end
end
