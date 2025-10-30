with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure concurrent_messages is

   -- 定义一个任务类型用于并行打印消息
   task type Printer (ID : Integer);
   
   task body Printer is
      use Ada.Numerics.Float_Random;
      Gen : Generator;
      Rand_Delay : Float;
   begin
      Reset(Gen);
      for I in 1..3 loop
         Rand_Delay := Random(Gen) * 0.5; -- 生成0-0.5秒之间的随机延迟
         Put("Task #" & Integer'Image(ID) & " - ");
         Put("Message #" & Integer'Image(I));
         New_Line;
         delay Rand_Delay; -- 随机延迟以展示并行性
      end loop;
      Put_Line("Task #" & Integer'Image(ID) & " completed.");
   end Printer;

   -- 创建多个任务实例
   P1 : Printer(ID => 1);
   P2 : Printer(ID => 2);
   P3 : Printer(ID => 3);
   P4 : Printer(ID => 4);

begin
   Put_Line("Main program waiting for tasks to complete...");
   -- 任务会在程序结束时自动等待完成
   Put_Line("All tasks finished!");
end concurrent_messages;