import { Router } from "express";
import {
    deleteBook,
    getBook,
    getBooks,
    patchBook,
    postBook,
} from "../controllers/books.controller.js";

export const booksRouter = Router();

booksRouter.get("/", getBooks);
booksRouter.get("/:id", getBook);
booksRouter.post("/", postBook);
booksRouter.patch("/:id", patchBook);
booksRouter.delete("/:id", deleteBook);
