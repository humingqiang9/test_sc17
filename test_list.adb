with Ada.Text_IO; use Ada.Text_IO;
with Generic_List;

procedure Test_List is
    package Integer_List is new Generic_List(Integer);
    use Integer_List;
    
    My_List : List := Create;
begin
    Put_Line("Testing Generic List Package");
    
    Append(My_List, 10);
    Append(My_List, 20);
    Append(My_List, 30);
    
    Put_Line("List length: " & Integer'Image(Length(My_List)));
    Put_Line("First element: " & Integer'Image(Get(My_List, 0)));
    Put_Line("Second element: " & Integer'Image(Get(My_List, 1)));
    Put_Line("Third element: " & Integer'Image(Get(My_List, 2)));
    
    Remove(My_List, 1); -- Remove middle element
    
    Put_Line("After removing middle element:");
    Put_Line("List length: " & Integer'Image(Length(My_List)));
    Put_Line("First element: " & Integer'Image(Get(My_List, 0)));
    Put_Line("Second element: " & Integer'Image(Get(My_List, 1)));
    
    Put_Line("Is empty? " & Boolean'Image(Is_Empty(My_List)));
    
    Clear(My_List);
    Put_Line("After clearing - Is empty? " & Boolean'Image(Is_Empty(My_List)));
    
    Put_Line("Test completed successfully!");
end Test_List;