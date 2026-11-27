import express from "express";
import { errorHandler } from "./middleware/error-handler.js";
import { requestLogger } from "./middleware/logger.js";
import { booksRouter } from "./routes/books.routes.js";
import { healthRouter } from "./routes/health.routes.js";

export const app = express();

// Middlewares
app.use(express.json());
app.use(requestLogger);

// Routes
app.use("/", healthRouter);
app.use("/api/books", booksRouter);

// Centralized error handler
app.use(errorHandler);
