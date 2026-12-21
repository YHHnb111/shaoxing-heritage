package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.entity.Activity;
import com.zyufl.backend.entity.ActivityRegistration;
import com.zyufl.backend.entity.Orders;
import com.zyufl.backend.service.ActivityRegistrationService;
import com.zyufl.backend.service.ActivityService;
import com.zyufl.backend.service.OrdersService;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 管理端数据导出：订单与活动报名导出为 CSV，可直接用 Excel 打开。
 */
@RestController
public class ExportController {

    private static final DateTimeFormatter TIME_FORMAT = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    private static final String[] ORDER_STATUS = {"待付款", "待发货", "待收货", "已完成", "退款", "已取消"};
    private static final String[] REG_STATUS = {"待审核", "已通过", "已拒绝", "已取消"};

    private final OrdersService ordersService;
    private final ActivityService activityService;
    private final ActivityRegistrationService registrationService;

    public ExportController(OrdersService ordersService,
                            ActivityService activityService,
                            ActivityRegistrationService registrationService) {
        this.ordersService = ordersService;
        this.activityService = activityService;
        this.registrationService = registrationService;
    }

    @GetMapping("/admin/export/orders")
    public void exportOrders(HttpServletResponse response) throws IOException {
        prepare(response, "订单列表");
        List<Orders> list = ordersService.list(new LambdaQueryWrapper<Orders>()
                .orderByDesc(Orders::getId));

        try (PrintWriter writer = response.getWriter()) {
            writer.println("订单号,用户ID,订单金额,实付金额,状态,收货人,联系电话,收货地址,创建时间");
            for (Orders o : list) {
                writer.printf("%s,%s,%s,%s,%s,%s,%s,%s,%s%n",
                        csv(o.getOrderNo()),
                        csv(o.getUserId()),
                        csv(o.getTotalAmount()),
                        csv(o.getPayAmount()),
                        csv(statusText(ORDER_STATUS, o.getStatus())),
                        csv(o.getShippingName()),
                        csv(o.getShippingPhone()),
                        csv(o.getShippingAddress()),
                        csv(o.getCreateTime() == null ? "" : o.getCreateTime().format(TIME_FORMAT)));
            }
        }
    }

    @GetMapping("/admin/export/registrations")
    public void exportRegistrations(HttpServletResponse response) throws IOException {
        prepare(response, "活动报名");
        List<ActivityRegistration> list = registrationService.list(
                new LambdaQueryWrapper<ActivityRegistration>().orderByDesc(ActivityRegistration::getId));
        Map<Long, String> activityNames = activityService.list().stream()
                .collect(Collectors.toMap(Activity::getId, Activity::getTitle, (a, b) -> a));

        try (PrintWriter writer = response.getWriter()) {
            writer.println("活动名称,用户ID,报名状态,备注,报名时间");
            for (ActivityRegistration r : list) {
                writer.printf("%s,%s,%s,%s,%s%n",
                        csv(activityNames.getOrDefault(r.getActivityId(), "活动" + r.getActivityId())),
                        csv(r.getUserId()),
                        csv(statusText(REG_STATUS, r.getStatus())),
                        csv(r.getRemark()),
                        csv(r.getCreateTime() == null ? "" : r.getCreateTime().format(TIME_FORMAT)));
            }
        }
    }

    private void prepare(HttpServletResponse response, String fileName) {
        String encoded = URLEncoder.encode(fileName + ".csv", StandardCharsets.UTF_8).replace("+", "%20");
        response.setContentType("text/csv;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename*=UTF-8''" + encoded);
    }

    private String statusText(String[] dict, Integer status) {
        if (status == null || status < 0 || status >= dict.length) {
            return "未知";
        }
        return dict[status];
    }

    private String csv(Object value) {
        if (value == null) {
            return "";
        }
        String text = value.toString().replace("\"", "\"\"");
        if (text.contains(",") || text.contains("\"") || text.contains("\n")) {
            return "\"" + text + "\"";
        }
        return text;
    }
}
