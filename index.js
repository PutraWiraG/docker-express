const express = require("express");
const { Pool } = require("pg");

const app = express();

const PORT = process.env.PORT || 3000;

const pool = new Pool({
    host: process.env.DB_HOST || "localhost",
    port: process.env.DB_PORT || 5432,
    user: process.env.DB_USER || "putra",
    password: process.env.DB_PASSWORD || "belajar123",
    database: process.env.DB_NAME || "belajar_devops",
});

app.get("/", (req, res) => {
    res.json({
        success: true,
        message: "Hello from Docker!",
    });
});

app.get('/health', (req, res) => {
    res.json({
        status: 'ok'
    });
});

app.get("/users", async (req, res) => {
    try {
        const result = await pool.query("SELECT * FROM users");

        res.json({
            success: true,
            data: result.rows,
        });
    } catch (error) {
        console.error(error);

        res.status(500).json({
            success: false,
            message: "Database error",
        });
    }
});

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});
