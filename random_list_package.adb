with Unchecked_Deallocation;
generic
    type Item_Type is private;
package body Generic_List is

    procedure Free is new Unchecked_Deallocation(Node, Node_Ptr);

    function Create return List is
        Result : List;
    begin
        Result.Head := null;
        Result.Size := 0;
        return Result;
    end Create;

    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => null);
    begin
        if L.Head = null then
            L.Head := New_Node;
        else
            -- Traverse to the end of the list
            declare
                Current : Node_Ptr := L.Head;
            begin
                while Current.Next /= null loop
                    Current := Current.Next;
                end loop;
                Current.Next := New_Node;
            end;
        end if;
        L.Size := L.Size + 1;
    end Append;

    function Get(L : in List; Index : in Integer) return Item_Type is
        Current : Node_Ptr := L.Head;
        Counter : Integer := 0;
    begin
        if Index < 0 or Index >= L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        return Current.Data;
    end Get;

    function Length(L : in List) return Integer is
    begin
        return L.Size;
    end Length;

    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;

    procedure Remove(L : in out List; Index : in Integer) is
        Current : Node_Ptr;
        Previous : Node_Ptr := null;
        Counter : Integer := 0;
    begin
        if Index < 0 or Index >= L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := L.Head;
        
        -- Find the node to remove
        while Counter < Index loop
            Previous := Current;
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        -- Remove the node
        if Previous = null then
            -- Removing the head
            L.Head := Current.Next;
        else
            Previous.Next := Current.Next;
        end if;
        
        -- Free the memory
        Free(Current);
        L.Size := L.Size - 1;
    end Remove;

    procedure Clear(L : in out List) is
        Current : Node_Ptr := L.Head;
        Temp : Node_Ptr;
    begin
        while Current /= null loop
            Temp := Current.Next;
            Free(Current);
            Current := Temp;
        end loop;
        L.Head := null;
        L.Size := 0;
    end Clear;

    procedure Free is new Unchecked_Deallocation(Node, Node_Ptr);

end Generic_List;