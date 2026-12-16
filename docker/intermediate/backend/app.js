const express = require("express");

const app = express();

app.use(express.json());

app.get("/api/message", (req, res) => {
    res.json({
        message: "Hello from Backend!",
        status: "success",
        application: "Recruitment Backend"
    });
});

app.get("/health", (req, res) => {
    res.json({
        status: "UP"
    });
});

app.listen(3000, "0.0.0.0", () => {
    console.log("Backend running on port 3000");
});