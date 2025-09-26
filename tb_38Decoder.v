// 4位计数器模块，带有异步复位功能
module counter_4bit (
    input wire clk,         // 时钟信号
    input wire rst_n,       // 异步复位信号，低电平有效
    output reg [3:0] count  // 4位计数输出
);

// 时钟上升沿触发，或复位信号有效时执行
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // 复位时计数清零
        count <= 4'b0000;
    end else begin
        // 时钟上升沿时计数加1
        count <= count + 1'b1;
    end
end

endmodule

// 测试模块（Testbench）
module tb_counter_4bit;

reg clk;
reg rst_n;
wire [3:0] count;

// 实例化计数器模块
counter_4bit uut (
    .clk(clk),
    .rst_n(rst_n),
    .count(count)
);

// 生成时钟信号，周期为10ns
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// 测试过程
initial begin
    // 初始化信号
    rst_n = 0;  // 初始复位
    
    // 保持复位15ns
    #15;
    rst_n = 1;  // 释放复位
    
    // 运行50ns后结束仿真
    #50;
    $finish;
end

// 监控输出
initial begin
    $monitor("Time = %0t, clk = %b, rst_n = %b, count = %b (%d)", 
             $time, clk, rst_n, count, count);
end

endmodule
