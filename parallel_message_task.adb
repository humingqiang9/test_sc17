with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; use Ada.Task_Identification;

procedure parallel_message_task is

   task type Message_Task;
   
   task body Message_Task is
      My_Id : Task_Id := Current_Task;
      Task_Number : Integer;
   begin
      Task_Number := Integer(My_Id.Tid); -- 获取任务ID作为编号
      for I in 1..5 loop
         Put_Line("Task " & Integer'Image(Task_Number) & " - Message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以观察并行效果
      end loop;
   exception
      when others =>
         Put_Line("Task " & Integer'Image(Task_Number) & " encountered an error.");
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 任务会在程序结束时自动等待完成
   
   Put_Line("All tasks completed.");
end parallel_message_task;