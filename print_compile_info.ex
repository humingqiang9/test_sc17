defmodule PrintCompileInfo do
  @moduledoc """
  模块包含一个宏用于打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取当前时间戳用于生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    quote do
      # 在运行时获取编译时信息
      compile_info = %{
        file: __ENV__.file,
        line: __ENV__.line,
        module: __ENV__.module,
        function: __ENV__.function,
        message: unquote(message),
        timestamp: DateTime.utc_now() |> DateTime.to_string()
      }

      # 将信息保存到随机命名的文件中
      File.write(unquote(filename), inspect(compile_info, pretty: true))
      
      IO.puts("Compile-time info saved to: #{unquote(filename)}")
      IO.inspect(unquote(message))
      unquote(message)
    end
  end
end

# 使用示例
defmodule TestModule do
  require PrintCompileInfo

  def test_function do
    PrintCompileInfo.print_compile_info("This is a compile-time message")
    :ok
  end
end