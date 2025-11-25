<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Obtener mensajes de error y éxito
    String errorRegistro = (String) request.getAttribute("errorRegistro");
    String errorLogin = (String) request.getAttribute("errorLogin");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Page</title>
    <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
    <script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap');
        *{margin:0;padding:0;box-sizing:border-box;font-family:"Montserrat",sans-serif;}

        body{
            display:flex;justify-content:center;align-items:center;
            height:100vh;background:#f0f4f3;
        }

        .container{
            width:800px;height:500px;position:relative;
            background:#fff;border-radius:15px;overflow:hidden;
            box-shadow:0 0 10px rgba(0,0,0,0.3);
            display:flex;
        }

        .form-container{
            position:absolute;top:0;height:100%;transition:all 0.6s ease-in-out;
        }

        .sign-in-container{
            left:0;width:50%;z-index:2;
        }

        .sign-up-container{
            left:0;width:50%;opacity:0;z-index:1;
        }

        .container.toggle .sign-in-container{
            transform:translateX(100%);
        }

        .container.toggle .sign-up-container{
            transform:translateX(100%);
            opacity:1;z-index:5;
        }

        form{
            background:#fff;display:flex;flex-direction:column;
            align-items:center;justify-content:center;
            padding:0 50px;height:100%;text-align:center;
        }

        h2{margin-bottom:20px;}

        .container-input{
            width:100%;max-width:300px;height:40px;margin:10px 0;
            display:flex;align-items:center;gap:8px;padding:0 15px;
            background:#eee;
        }
        .container-input input{border:none;outline:none;background:inherit;width:100%;}

        .button{
            margin-top:20px;width:170px;height:45px;border:none;border-radius:5px;
            background:#3AB397;color:#fff;cursor:pointer;
        }
        .button:hover{background:#2F8E78;}

        /* Panel de bienvenida */
        .overlay-container{
            position:absolute;top:0;left:50%;width:50%;height:100%;
            overflow:hidden;transition:transform 0.6s ease-in-out;z-index:100;
        }
        .container.toggle .overlay-container{transform:translateX(-100%);}

        .overlay{
            background:#3AB397;color:#fff;position:relative;left:-100%;
            height:100%;width:200%;transform:translateX(0);
            transition:transform 0.6s ease-in-out;
            display:flex;
        }
        .container.toggle .overlay{transform:translateX(50%);}

        .overlay-panel{
            display:flex;flex-direction:column;align-items:center;justify-content:center;
            text-align:center;padding:0 40px;width:50%;transition:transform 0.6s ease-in-out;
        }
        .overlay-panel h3{font-size:30px;margin-bottom:10px;}
        .overlay-panel p{font-size:14px;margin-bottom:20px;}
        .overlay-panel .button{background:transparent;border:2px solid #fff;}

        /* ESTILOS PARA ALERTAS */
        .alert {
            padding: 10px 15px;
            margin-bottom: 15px;
            border-radius: 5px;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 8px;
            animation: slideDown 0.3s ease-out;
            width: 100%;
            max-width: 300px;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-error {
            background: #fee;
            color: #c33;
            border: 1px solid #fcc;
        }

        .alert-success {
            background: #dfd;
            color: #2a6;
            border: 1px solid #afa;
        }

        .alert ion-icon {
            font-size: 18px;
            flex-shrink: 0;
        }
    </style>
</head>
<body>
<div class="container" id="container">
    <!-- Formulario Iniciar Sesión -->
    <div class="form-container sign-in-container">
        <form action="login" method="post">
            <h2>Iniciar Sesión</h2>

            <!-- Mensaje de error de login -->
            <% if (errorLogin != null) { %>
            <div class="alert alert-error">
                <ion-icon name="alert-circle"></ion-icon>
                <span><%= errorLogin %></span>
            </div>
            <% } %>

            <!-- Mensaje de éxito (registro exitoso) -->
            <% if (success != null) { %>
            <div class="alert alert-success">
                <ion-icon name="checkmark-circle"></ion-icon>
                <span><%= success %></span>
            </div>
            <% } %>

            <div class="container-input">
                <ion-icon name="person-circle-outline"></ion-icon>
                <input type="text" name="identificacion" placeholder="Número identificación" required>
            </div>
            <div class="container-input">
                <ion-icon name="lock-closed-outline"></ion-icon>
                <input type="password" name="contrasena" placeholder="Contraseña" required>
            </div>
            <button type="submit" class="button">INICIAR SESIÓN</button>
        </form>
    </div>

    <!-- Formulario Registrarse -->
    <div class="form-container sign-up-container">
        <form action="registro" method="post">
            <h2>Registrarse</h2>

            <!-- Mensaje de error de registro -->
            <% if (errorRegistro != null) { %>
            <div class="alert alert-error">
                <ion-icon name="alert-circle"></ion-icon>
                <span><%= errorRegistro %></span>
            </div>
            <% } %>

            <div class="container-input">
                <ion-icon name="person-circle-outline"></ion-icon>
                <input type="text" name="identificacion" placeholder="Número identificación" required>
            </div>
            <div class="container-input">
                <ion-icon name="id-card-outline"></ion-icon>
                <input type="text" name="nombre" placeholder="Nombre" required>
            </div>
            <div class="container-input">
                <ion-icon name="call-outline"></ion-icon>
                <input type="tel" name="telefono" placeholder="Número de teléfono" required>
            </div>
            <div class="container-input">
                <ion-icon name="mail-outline"></ion-icon>
                <input type="email" name="correo" placeholder="Correo electrónico" required>
            </div>
            <div class="container-input">
                <ion-icon name="lock-closed-outline"></ion-icon>
                <input type="password" name="contrasena" placeholder="Contraseña" required>
            </div>
            <button type="submit" class="button">REGISTRARSE</button>
        </form>
    </div>

    <!-- Panel de bienvenida -->
    <div class="overlay-container">
        <div class="overlay">
            <div class="overlay-panel overlay-left">
                <h3>¡Bienvenido de nuevo!</h3>
                <p>Para mantenerte conectado inicia sesión con tus datos</p>
                <button type="button" class="button" id="btn-sign-in">Iniciar Sesión</button>
            </div>
            <div class="overlay-panel overlay-right">
                <h3>¡Hola!</h3>
                <p>Regístrate con tus datos personales para usar todas las funciones</p>
                <button type="button" class="button" id="btn-sign-up">Registrarse</button>
            </div>
        </div>
    </div>
</div>

<script>
    const container = document.getElementById("container");
    const btnSignUp = document.getElementById("btn-sign-up");
    const btnSignIn = document.getElementById("btn-sign-in");

    btnSignUp.addEventListener("click", () => {
        container.classList.add("toggle");
    });

    btnSignIn.addEventListener("click", () => {
        container.classList.remove("toggle");
    });

    // Si hay error de registro, mostrar automáticamente el formulario de registro
    <% if (errorRegistro != null) { %>
    container.classList.add("toggle");
    <% } %>

    // Si hay mensaje de éxito, mostrar el formulario de login
    <% if (success != null) { %>
    container.classList.remove("toggle");
    <% } %>
</script>
</body>
</html>