<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Select Role</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      margin: 0;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #141e30, #243b55);
    }

    .container {
      text-align: center;
      color: white;
      background: rgba(255, 255, 255, 0.08);
      padding: 50px 40px;
      border-radius: 25px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
      backdrop-filter: blur(12px);
      max-width: 420px;
      width: 90%;
    }

    h1 {
      font-size: 2.6rem;
      margin-bottom: 40px;
      letter-spacing: 1px;
      text-shadow: 0 3px 12px rgba(0, 0, 0, 0.6);
    }

    .button-group {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    .btn {
      background: linear-gradient(135deg, #00c6ff, #0072ff);
      color: white;
      padding: 14px 32px;
      font-size: 1.2rem;
      font-weight: bold;
      border-radius: 50px;
      text-decoration: none;
      box-shadow: 0 6px 18px rgba(0, 114, 255, 0.4);
      transition: all 0.3s ease;
    }

    .btn:hover {
      background: linear-gradient(135deg, #0072ff, #00c6ff);
      transform: translateY(-5px) scale(1.05);
      box-shadow: 0 10px 28px rgba(0, 114, 255, 0.6);
    }

    @media (min-width: 600px) {
      .button-group {
        flex-direction: row;
        justify-content: center;
      }
    }
  </style>
</head>
<body>

  <div class="container">
    <h1>✨ Select Your Role</h1>
    <div class="button-group">
      <a href="OwnerLogin.html" class="btn">👤 Owner</a>
      <a href="SeeAllCars.html" class="btn">🚘 User</a>
    </div>
  </div>

</body>
</html>
