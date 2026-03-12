
//在 C 代码中，你的 LED 闪烁逻辑是基于 GPIO0 的 GPIO_Pin_0 来控制的。在 FPGA 硬件层面，我们需要写一个顶层（Top）模块，把 EMPU 的 gpio 接口引出
module top(
    input  sys_clk,    // Tang Nano 4K 外部晶振时钟
    input  sys_rst_n,  // 复位信号（连接到物理按键）
    inout  [15:0] gpio // EMPU 的 16 位 GPIO 总线
);

    // 实例化刚才通过 IP Core Generator 生成的 EMPU
    // 注意：模块名 Gowin_EMPU_Top 需与生成的 gowin_empu.v 内部的模块名保持一致
    Gowin_EMPU_Top empu_inst (
        .sys_clk(sys_clk),
        .reset_n(sys_rst_n),
        .gpio(gpio)
    );

endmodule
