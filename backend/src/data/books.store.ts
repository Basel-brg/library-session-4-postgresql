import type { Book, CreateBookInput, UpdateBookInput } from "../schemas/book.schema.js";

const books: Book[] = [
    {
        id: crypto.randomUUID(),
        title: "Clean Code",
        author: "Robert C. Martin",
        genre: "Software Engineering",
        available: true,
    },
    {
        id: crypto.randomUUID(),
        title: "Designing Data-Intensive Applications",
        author: "Martin Kleppmann",
        genre: "Distributed Systems",
        available: true,
    },
];

export function findAllBooks(): Book[] {
    return books;
}

export function findBookById(id: string): Book | undefined {
    return books.find((book) => book.id === id);
}

export function insertBook(input: CreateBookInput): Book {
    const book: Book = {
        id: crypto.randomUUID(),
        ...input,
    };
    books.push(book);
    return book;
}

export function updateBookById(id: string, input: UpdateBookInput): Book | undefined {
    const index = books.findIndex((book) => book.id === id);
    if (index === -1) {
        return undefined;
    }

    const updated: Book = {
        ...books[index],
        ...input,
    };
    books[index] = updated;
    return updated;
}

export function deleteBookById(id: string): boolean {
    const index = books.findIndex((book) => book.id === id);
    if (index === -1) {
        return false;
    }
    books.splice(index, 1);
    return true;
}
