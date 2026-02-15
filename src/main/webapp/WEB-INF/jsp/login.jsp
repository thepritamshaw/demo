<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>

    <script src="https://unpkg.com/vue@3/dist/vue.global.js"></script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            padding: 40px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        #app {
            max-width: 400px;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 6px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        form > div {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }

        input[type="text"],
        input[type="password"],
        select {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        span {
            font-size: 12px;
            color: red;
            margin-top: 4px;
            display: block;
        }

        button {
            width: 100%;
            padding: 10px;
            background-color: #1976d2;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
        }

        button:hover {
            background-color: #145ca4;
        }

        @media (max-width: 768px) {
            body {
                padding: 20px;
            }

            #app {
                max-width: 100%;
                padding: 20px;
            }

            h2 {
                font-size: 20px;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }

            #app {
                padding: 15px;
            }

            h2 {
                font-size: 18px;
            }

            button {
                font-size: 12px;
            }
        }
    </style>
</head>

<body>

<h2>Login</h2>

<div id="app">
    <form action="login" method="post" @submit="validate">

        <div>
            <label>User ID</label>
            <input type="text" v-model="userId">
            <span>{{ errors.userId }}</span>
        </div>

        <div>
            <label>Password</label>
            <input type="password" v-model="password">
            <span>{{ errors.password }}</span>
        </div>

        <div>
            <label>Role</label>
            <select v-model="role">
                <option value="">Select role</option>
                <option>Developer</option>
                <option>Tester</option>
                <option>Manager</option>
            </select>
            <span>{{ errors.role }}</span>
        </div>

        <input type="hidden" name="userId" :value="userId">
        <input type="hidden" name="role" :value="role">
        <input type="hidden" name="password" :value="password">

        <button type="submit">Login</button>
    </form>
</div>

<script>
const { createApp } = Vue;

createApp({
    data() {
        return {
            userId: '',
            password: '',
            role: '',
            errors: {}
        }
    },
    methods: {
        validate(event) {
            this.errors = {};

            const userIdRegex = /^[A-Za-z0-9]{6,}$/;
            const passwordRegex =
                /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{7,}$/;

            if (!this.userId) {
                this.errors.userId = "UserId required";
            } else if (!userIdRegex.test(this.userId)) {
                this.errors.userId = "UserId must be at least 6 characters";
            }

            if (!this.password) {
                this.errors.password = "Password required";
            } else if (!passwordRegex.test(this.password)) {
                this.errors.password =
                    "Password must be at least 7 characters with uppercase, lowercase, number & special character";
            }

            if (!this.role) {
                this.errors.role = "Role required";
            }

            if (Object.keys(this.errors).length > 0) {
                event.preventDefault();
            }
        }
    }
}).mount("#app");
</script>

</body>
</html>
