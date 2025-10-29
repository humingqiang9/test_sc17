with Ada.Text_IO;

procedure Parallel_Printing is

   task type Printer_Task (ID : Integer);
   
   task body Printer_Task is
   begin
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Task" & Integer'Image(ID) & ": Message " & Integer'Image(I));
         delay 0.2;
      end loop;
   end Printer_Task;

   T1 : Printer_Task (1);
   T2 : Printer_Task (2);
   T3 : Printer_Task (3);

begin
   Ada.Text_IO.Put_Line("Main procedure: Starting parallel tasks...");
   
   -- Wait for all tasks to complete
   delay 2.0;
   
   Ada.Text_IO.Put_Line("Main procedure: All tasks completed.");
end Parallel_Printing;