import {
    deleteBookById,
    findAllBooks,
    findBookById,
    insertBook,
    updateBookById,
} from "../data/books.store.js";
import { HttpError } from "../errors/http-error.js";
import type { Book, CreateBookInput, UpdateBookInput } from "../schemas/book.schema.js";

export function getAllBooks(): Book[] {
    const books = findAllBooks();
    console.log(`[${new Date().toISOString()}] [BOOKS_SERVICE] LIST_BOOKS count=${books.length}`);
    return books;
}

export function getBookById(id: string): Book {
    const book = findBookById(id);
    if (!book) {
        console.warn(`[${new Date().toISOString()}] [BOOKS_SERVICE] GET_BOOK_NOT_FOUND id=${id}`);
        throw new HttpError(404, "Book not found");
    }
    console.log(`[${new Date().toISOString()}] [BOOKS_SERVICE] GET_BOOK id=${book.id} title="${book.title}"`);
    return book;
}

export function createNewBook(input: CreateBookInput): Book {
    const created = insertBook(input);
    console.log(
        `[${new Date().toISOString()}] [BOOKS_SERVICE] CREATE_BOOK id=${created.id} title="${created.title}" available=${created.available}`
    );
    return created;
}

export function updateExistingBook(id: string, input: UpdateBookInput): Book {
    const updated = updateBookById(id, input);
    if (!updated) {
        console.warn(`[${new Date().toISOString()}] [BOOKS_SERVICE] UPDATE_BOOK_NOT_FOUND id=${id}`);
        throw new HttpError(404, "Book not found");
    }
    console.log(
        `[${new Date().toISOString()}] [BOOKS_SERVICE] UPDATE_BOOK id=${updated.id} fields=${Object.keys(input).join(",")}`
    );
    return updated;
}

export function removeBook(id: string): void {
    const deleted = deleteBookById(id);
    if (!deleted) {
        console.warn(`[${new Date().toISOString()}] [BOOKS_SERVICE] DELETE_BOOK_NOT_FOUND id=${id}`);
        throw new HttpError(404, "Book not found");
    }
    console.log(`[${new Date().toISOString()}] [BOOKS_SERVICE] DELETE_BOOK id=${id}`);
}
