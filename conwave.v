module wave1();
  parameter cycle=10;
  reg wave;
  
  initial begin
    wave = 0;  // 初始值
    forever begin  // 永久循环，持续翻转
      #(cycle/2) wave = ~wave;  // 每5个时间单位翻转一次
    end
  end
  
  initial $monitor($time, " wave=%b", wave);  // 监控打印
endmodule