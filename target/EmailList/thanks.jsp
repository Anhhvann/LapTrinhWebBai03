<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Murach - Thank You</title>
    <link rel="stylesheet" href="main.css" type="text/css">
    <style>
        .thanks-container {
            max-width: 600px;
            margin: 30px auto;
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .thanks-container h1 {
            color: #008080;
            text-align: center;
            margin-bottom: 20px;
        }

        .info-section {
            background-color: #fafafa;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 20px;
            margin: 20px 0;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            margin: 10px 0;
            border-bottom: 1px solid #eee;
            padding-bottom: 10px;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: bold;
            color: #555;
            width: 40%;
        }

        .info-value {
            color: #333;
            word-break: break-all;
            width: 60%;
            text-align: right;
        }

        .button-group {
            text-align: center;
            margin-top: 30px;
        }

        .return-btn {
            display: inline-block;
            padding: 10px 30px;
            background-color: #008080;
            color: #fff;
            text-decoration: none;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            transition: background-color 0.3s;
            margin: 5px;
        }

        .return-btn:hover {
            background-color: #006666;
        }

        .success-message {
            background-color: #e8f5e9;
            border: 1px solid #c8e6c9;
            color: #388e3c;
            padding: 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            font-weight: bold;
            text-align: center;
        }

        .icon-check {
            color: #4caf50;
            font-size: 24px;
            margin-right: 10px;
        }
    </style>
</head>

<body>
<div class="thanks-container">
    <div class="success-message">
        <span class="icon-check">✓</span>Cảm ơn bạn đã đăng ký!
    </div>

    <h1>Thông tin của bạn đã được lưu</h1>

    <p style="text-align: center; color: #666;">Dưới đây là thông tin bạn vừa cung cấp:</p>

    <div class="info-section">
        <div class="info-row">
            <span class="info-label">Tên:</span>
            <span class="info-value">${user.firstName} ${user.lastName}</span>
        </div>

        <div class="info-row">
            <span class="info-label">Email:</span>
            <span class="info-value">${user.email}</span>
        </div>

        <c:if test="${user.dateOfBirth != null && user.dateOfBirth != ''}">
            <div class="info-row">
                <span class="info-label">Ngày sinh:</span>
                <span class="info-value">${user.dateOfBirth}</span>
            </div>
        </c:if>

        <c:if test="${user.source != null && user.source != ''}">
            <div class="info-row">
                <span class="info-label">Bạn biết về chúng tôi từ:</span>
                <span class="info-value">${user.source}</span>
            </div>
        </c:if>

        <div class="info-row">
            <span class="info-label">Quan tâm nhận thông báo:</span>
            <span class="info-value">
                <c:if test="${user.interestedInAnnouncements}">
                    <span style="color: #4caf50;">✓ Có</span>
                </c:if>
                <c:if test="${!user.interestedInAnnouncements}">
                    <span style="color: #d32f2f;">✗ Không</span>
                </c:if>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Nhận email thông báo:</span>
            <span class="info-value">
                <c:if test="${user.interestedInEmailAnnouncements}">
                    <span style="color: #4caf50;">✓ Có</span>
                </c:if>
                <c:if test="${!user.interestedInEmailAnnouncements}">
                    <span style="color: #d32f2f;">✗ Không</span>
                </c:if>
            </span>
        </div>

        <c:if test="${user.preferredContact != null && user.preferredContact != ''}">
            <div class="info-row">
                <span class="info-label">Liên hệ qua:</span>
                <span class="info-value">
                    <c:choose>
                        <c:when test="${user.preferredContact == 'email'}">Email hoặc thư</c:when>
                        <c:when test="${user.preferredContact == 'emailonly'}">Chỉ email</c:when>
                        <c:when test="${user.preferredContact == 'post'}">Thư</c:when>
                        <c:otherwise>${user.preferredContact}</c:otherwise>
                    </c:choose>
                </span>
            </div>
        </c:if>
    </div>

    <p style="text-align: center; margin: 20px 0; color: #666;">
        Để đăng ký một email khác, vui lòng nhấn nút "Quay lại" hoặc sử dụng nút Back trong trình duyệt.
    </p>

    <div class="button-group">
        <form action="emailList" method="get" style="display: inline;">
            <input type="hidden" name="action" value="join">
            <input type="submit" value="← Quay lại" class="return-btn">
        </form>
    </div>
</div>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
</body>
</html>
