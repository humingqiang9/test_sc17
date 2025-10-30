generic
    type Item_Type is private;
package Generic_List is
    type List is private;
    
    -- Constructor
    function Create return List;
    
    -- Add an item to the list
    procedure Append(L : in out List; Item : in Item_Type);
    
    -- Get item at index
    function Get(L : in List; Index : in Integer) return Item_Type;
    
    -- Get list length
    function Length(L : in List) return Integer;
    
    -- Check if list is empty
    function Is_Empty(L : in List) return Boolean;
    
    -- Remove item at index
    procedure Remove(L : in out List; Index : in Integer);
    
    -- Clear all items from list
    procedure Clear(L : in out List);
    
private
    type Node;
    type Node_Ptr is access Node;
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Integer := 0;
    end record;

end Generic_List;