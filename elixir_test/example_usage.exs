# 导入宏定义
Code.compile_file("/workspace/print_compile_info.ex")

defmodule ExampleModule do
  require PrintCompileInfo

  def example_function do
    PrintCompileInfo.print_compile_info("Example compile-time message")
    :ok
  end

  def another_example do
    PrintCompileInfo.print_compile_info("Another example with different content")
    :completed
  end
end

# 调用函数以触发宏的执行
IO.puts("Executing example_function...")
ExampleModule.example_function()

IO.puts("\nExecuting another_example...")
ExampleModule.another_example()

IO.puts("\nCheck the generated .ex files in the current directory for compile-time information.")