import '../models/book.dart';

class BooksApi {
  // Simulasi data buku (gunakan API real untuk production)
  Future<List<Book>> getBooks() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      Book(
        id: '1',
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        description:
            'A classic novel set in the Jazz Age that explores themes of decadence, idealism, resistance to change, and excess.',
        coverUrl: 'https://covers.openlibrary.org/b/id/7222246-L.jpg',
        category: 'Classic',
        rating: 4.5,
        pages: 180,
        publishYear: '1925',
      ),
      Book(
        id: '2',
        title: 'To Kill a Mockingbird',
        author: 'Harper Lee',
        description:
            'A gripping tale of racial injustice and childhood innocence in the American South.',
        coverUrl: 'https://covers.openlibrary.org/b/id/8228691-L.jpg',
        category: 'Classic',
        rating: 4.8,
        pages: 324,
        publishYear: '1960',
      ),
      Book(
        id: '3',
        title: '1984',
        author: 'George Orwell',
        description:
            'A dystopian social science fiction novel and cautionary tale about the dangers of totalitarianism.',
        coverUrl: 'https://covers.openlibrary.org/b/id/7222246-L.jpg',
        category: 'Science Fiction',
        rating: 4.7,
        pages: 328,
        publishYear: '1949',
      ),
      Book(
        id: '4',
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        description:
            'A romantic novel that critiques the British landed gentry at the end of the 18th century.',
        coverUrl: 'https://covers.openlibrary.org/b/id/8534541-L.jpg',
        category: 'Romance',
        rating: 4.6,
        pages: 432,
        publishYear: '1813',
      ),
      Book(
        id: '5',
        title: 'The Hobbit',
        author: 'J.R.R. Tolkien',
        description:
            'A fantasy novel about the adventures of hobbit Bilbo Baggins in Middle-earth.',
        coverUrl: 'https://covers.openlibrary.org/b/id/8490901-L.jpg',
        category: 'Fantasy',
        rating: 4.7,
        pages: 310,
        publishYear: '1937',
      ),
      Book(
        id: '6',
        title: 'Harry Potter and the Sorcerer\'s Stone',
        author: 'J.K. Rowling',
        description:
            'A young wizard discovers his magical heritage and attends Hogwarts School of Witchcraft and Wizardry.',
        coverUrl: 'https://covers.openlibrary.org/b/id/10521270-L.jpg',
        category: 'Fantasy',
        rating: 4.9,
        pages: 309,
        publishYear: '1997',
      ),
      Book(
        id: '7',
        title: 'The Catcher in the Rye',
        author: 'J.D. Salinger',
        description:
            'A story about teenage rebellion and alienation narrated by Holden Caulfield.',
        coverUrl: 'https://covers.openlibrary.org/b/id/8234422-L.jpg',
        category: 'Classic',
        rating: 4.0,
        pages: 277,
        publishYear: '1951',
      ),
      Book(
        id: '8',
        title: 'The Alchemist',
        author: 'Paulo Coelho',
        description:
            'A philosophical book about following your dreams and listening to your heart.',
        coverUrl: 'https://covers.openlibrary.org/b/id/8739161-L.jpg',
        category: 'Philosophy',
        rating: 4.3,
        pages: 208,
        publishYear: '1988',
      ),
    ];
  }
}