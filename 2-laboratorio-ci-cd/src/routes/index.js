// src/routes/index.js
const express = require("express");
const router = express.Router();

// Definindo a rota GET
router.get("/", (req, res) => {
  res.send("Hello, CI/CD!");
});

// Exporta o roteador
module.exports = router;
