# Reflection Lab 03

## Câu 1: mainAxisAlignment và crossAxisAlignment

Trong Row, trục chính là chiều ngang và trục chéo là chiều dọc.

mainAxisAlignment dùng để căn chỉnh các widget theo chiều ngang.

crossAxisAlignment dùng để căn chỉnh các widget theo chiều dọc.

Để căn các khối chữ nằm giữa theo chiều dọc trong Row, em sử dụng:

crossAxisAlignment: CrossAxisAlignment.center

## Câu 2: Stack và clipBehavior

Khi Positioned sử dụng top: -10, một phần widget sẽ nằm ra ngoài giới hạn của Stack.

Theo mặc định, Stack có thể cắt phần widget nằm ngoài giới hạn.

Vì vậy, em sử dụng:

clipBehavior: Clip.none

để cho phép huy hiệu hiển thị đầy đủ dù một phần nằm ngoài Stack.

## Câu 3: InkWell và Material

InkWell tạo hiệu ứng gợn sóng bằng cách vẽ hiệu ứng lên bề mặt Material.

Nếu InkWell không có Material làm widget cha gần nhất thì hiệu ứng gợn sóng có thể không hiển thị đúng.

Vì vậy, em bọc InkWell như sau:

Material(
  child: InkWell(
    onTap: () {},
  ),
)