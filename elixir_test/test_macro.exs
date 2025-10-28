# 导入宏定义
Code.compile_file("/workspace/print_compile_info.ex")

defmodule TestModule do
  require PrintCompileInfo

  def test_function do
    PrintCompileInfo.print_compile_info("This is a compile-time message")
    :ok
  end

  def another_test do
    PrintCompileInfo.print_compile_info("Another compile-time message with different content")
    :completed
  end
end

# 调用函数以测试宏
IO.puts("Calling test_function...")
TestModule.test_function()

IO.puts("Calling another_test...")
TestModule.another_test()