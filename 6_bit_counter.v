module counter_6 (
    input clk,
    input reset,
    input en,
    output reg [2:0] count,
    output reg co
);

    // بخش مربوط به شمارش (Sequential Logic)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // در حالت ریست، شمارنده صفر می‌شود
            count <= 3'b000;
        end
        else if (en) begin
            // اگر شمارنده به 5 رسید (حالت آخر)، بعدی می‌شود 0
            if (count == 3'd5) begin
                count <= 3'b000;
            end
            else begin
                // در غیر این صورت یکی اضافه کن
                count <= count + 1;
            end
        end
    end

    // بخش مربوط به خروجی Carry Out (Combinational Logic)
    // چون co به صورت output reg تعریف شده، از always @(*) استفاده می‌کنیم
    always @(*) begin
        if (count == 3'd5)
            co = 1'b1; // وقتی شمارش 5 است، co فعال می‌شود
        else
            co = 1'b0;
    end

endmodule