import '../models/quote_model.dart';

class QuotesData {
  static final List<Quote> quotes = [
    Quote(
      text: "The only way to do great work is to love what you do.",
      author: "Steve Jobs",
      category: "Motivation",
    ),
    Quote(
      text: "Innovation distinguishes between a leader and a follower.",
      author: "Steve Jobs",
      category: "Innovation",
    ),
    Quote(
      text: "Life is what happens when you're busy making other plans.",
      author: "John Lennon",
      category: "Life",
    ),
    Quote(
      text: "The future belongs to those who believe in the beauty of their dreams.",
      author: "Eleanor Roosevelt",
      category: "Dreams",
    ),
    Quote(
      text: "It is during our darkest moments that we must focus to see the light.",
      author: "Aristotle",
      category: "Wisdom",
    ),
    Quote(
      text: "Success is not final, failure is not fatal: it is the courage to continue that counts.",
      author: "Winston Churchill",
      category: "Success",
    ),
    Quote(
      text: "Be yourself; everyone else is already taken.",
      author: "Oscar Wilde",
      category: "Individuality",
    ),
    Quote(
      text: "Two things are infinite: the universe and human stupidity; and I'm not sure about the universe.",
      author: "Albert Einstein",
      category: "Humor",
    ),
    Quote(
      text: "In three words I can sum up everything I've learned about life: it goes on.",
      author: "Robert Frost",
      category: "Life",
    ),
    Quote(
      text: "The best time to plant a tree was 20 years ago. The second best time is now.",
      author: "Chinese Proverb",
      category: "Wisdom",
    ),
    Quote(
      text: "The only impossible journey is the one you never begin.",
      author: "Tony Robbins",
      category: "Motivation",
    ),
    Quote(
      text: "Your time is limited, don't waste it living someone else's life.",
      author: "Steve Jobs",
      category: "Life",
    ),
    Quote(
      text: "The way to get started is to quit talking and begin doing.",
      author: "Walt Disney",
      category: "Action",
    ),
    Quote(
      text: "Don't let yesterday take up too much of today.",
      author: "Will Rogers",
      category: "Wisdom",
    ),
    Quote(
      text: "You learn more from failure than from success. Don't let it stop you.",
      author: "Unknown",
      category: "Growth",
    ),
    Quote(
      text: "Believe you can and you're halfway there.",
      author: "Theodore Roosevelt",
      category: "Motivation",
    ),
    Quote(
      text: "The mind is everything. What you think you become.",
      author: "Buddha",
      category: "Wisdom",
    ),
    Quote(
      text: "Strive not to be a success, but rather to be of value.",
      author: "Albert Einstein",
      category: "Success",
    ),
  ];

  static List<String> get categories {
    return quotes.map((q) => q.category).toSet().toList()..sort();
  }
}