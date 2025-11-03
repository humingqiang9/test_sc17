-- Create a Lua table with methods using metatables
local MyTable = {}
MyTable.__index = MyTable  -- This allows the table to access its own methods

-- Constructor function to create new instances
function MyTable:new(value)
    local obj = {
        value = value or 0,
        items = {}
    }
    setmetatable(obj, self)
    return obj
end

-- Method to add an item
function MyTable:add(item)
    table.insert(self.items, item)
    print("Added: " .. item)
end

-- Method to get an item by index
function MyTable:get(index)
    return self.items[index]
end

-- Method to get the count of items
function MyTable:count()
    return #self.items
end

-- Method to set the value
function MyTable:set_value(val)
    self.value = val
end

-- Method to get the value
function MyTable:get_value()
    return self.value
end

-- Metamethod to handle string representation
function MyTable.__tostring(self)
    return "MyTable object with value: " .. self.value .. " and " .. self:count() .. " items"
end

-- Metamethod to handle addition operator
function MyTable.__add(self, other)
    local new_obj = MyTable:new(self.value + other.value)
    for i, item in ipairs(self.items) do
        table.insert(new_obj.items, item)
    end
    for i, item in ipairs(other.items) do
        table.insert(new_obj.items, item)
    end
    return new_obj
end

-- Metamethod to handle equality operator
function MyTable.__eq(self, other)
    return self.value == other.value and self:count() == other:count()
end

-- Create two instances
local obj1 = MyTable:new(10)
local obj2 = MyTable:new(20)

-- Use the methods
obj1:add("apple")
obj1:add("banana")
obj2:add("orange")

print(obj1)
print(obj2)

print("Obj1 value: " .. obj1:get_value())
print("Obj2 value: " .. obj2:get_value())

-- Test the addition metamethod
local obj3 = obj1 + obj2
print("Combined object: " .. obj3)

-- Test the equality metamethod
local obj4 = MyTable:new(10)
obj4:add("apple")
obj4:add("banana")
print("Are obj1 and obj4 equal? " .. tostring(obj1 == obj4))

return MyTable