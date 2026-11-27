import type { Request, Response } from "express";
import {
    bookIdParamSchema,
    createBookSchema,
    updateBookSchema,
} from "../schemas/book.schema.js";
import {
    createNewBook,
    getAllBooks,
    getBookById,
    removeBook,
    updateExistingBook,
} from "../services/books.service.js";

export function getBooks(_request: Request, response: Response): void {
    const books = getAllBooks();
    response.json({ books });
}

export function getBook(request: Request, response: Response): void {
    const { id } = bookIdParamSchema.parse(request.params);
    const book = getBookById(id);
    response.json({ book });
}

export function postBook(request: Request, response: Response): void {
    const data = createBookSchema.parse(request.body);
    const book = createNewBook(data);
    response.status(201).json({ book });
}

export function patchBook(request: Request, response: Response): void {
    const { id } = bookIdParamSchema.parse(request.params);
    const data = updateBookSchema.parse(request.body);
    const book = updateExistingBook(id, data);
    response.json({ book });
}

export function deleteBook(request: Request, response: Response): void {
    const { id } = bookIdParamSchema.parse(request.params);
    removeBook(id);
    response.json({ deleted: true, id });
}
