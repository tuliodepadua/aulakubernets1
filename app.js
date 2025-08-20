const express = require("express");
const app = express();
const PORT = 3000;

// Rota principal para demonstração Kubernetes
app.get("/hello", (req, res) => {
  res.json({
    message: "Hello from Kubernetes",
    hostname: require("os").hostname(),
    timestamp: new Date().toISOString(),
  });
});

// Health check para readinessProbe
app.get("/health", (req, res) => {
  res.json({ status: "OK" });
});

// Iniciar servidor
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Servidor rodando na porta ${PORT}`);
  console.log(`Hostname: ${require("os").hostname()}`);
});

// Graceful shutdown
process.on("SIGTERM", () => {
  console.log("Recebido SIGTERM, encerrando servidor...");
  process.exit(0);
});
