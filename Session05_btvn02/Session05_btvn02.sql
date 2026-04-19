/*
- Câu hỏi:
Giao diện trang chủ App có một dải banner tên là "Top 5 quán mới lên sàn". Yêu cầu chỉ lấy đúng 5 nhà hàng được thêm vào hệ thống gần đây nhất (dựa trên cột created_at).
Hiện trường giả: 
SELECT restaurant_name, created_at
FROM Restaurants
LIMIT 5;
Nỗi đau: Mỗi lần khách hàng tải lại app (refresh), danh sách 5 quán này lại hiển thị ngẫu nhiên các quán từ tít năm ngoái, không cố định và không phải là quán mới nhất.
- Câu trả lời:
Vì limit chỉ lấy 3 thằng đầu ngẫu nhiên, có thể là trùng các quán cũ từ năm ngoái vì database không đảm bảo thứ tự dữ liệu, do limit không quyết định vị trí.
- Cách sửa của em là phải sắp xếp ngày mới nhất đến cũ nhất dùng ORDER BY
*/
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;