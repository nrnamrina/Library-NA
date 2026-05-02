import 'package:flutter/material.dart';

void main() {
  runApp(const LibraryApp());
}

// ==========================================
// KONSTANTA WARNA (Sesuai kode pertama)
// ==========================================
class AppColors {
  static const Color fjord = Color(0xff8a1ddd); // Teal koleksi & edukasi
  static const Color oat = Color(0xff9250d8); // Krem gandum beranda luar
  static const Color sienna =
      Color(0xff7e09d8); // Merah bata/terakota buku favorit 2
  static const Color silt = Color(0xff9949d5); // Cokelat lumpur cari judul buku
  static const Color bark =
      Color(0xffcb75da); // Cokelat gelap kayu tombol + icon beranda liblary NA
  static const Color background = Color(0xfff5e2fc);
}

// ==========================================
// MODEL DATA
// ==========================================
class Book {
  String title;
  String category;
  String author;
  String description;
  String imageUrl;
  bool isFavorite;

  Book({
    required this.title,
    required this.category,
    required this.author,
    required this.description,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

// ==========================================
// DATA DUMMY GLOBAL
// ==========================================
List<Book> libraryData = [
  Book(
      title: 'Harry Potter',
      category: 'Novel',
      author: 'J.K. Rowling',
      description: 'Kisah petualangan penyihir muda di sekolah Hogwarts.',
      imageUrl:
          'https://m.media-amazon.com/images/I/81iqZ2HHD-L._AC_UF1000,1000_QL80_.jpg',
      isFavorite: true),
  Book(
      title: 'One Piece',
      category: 'Komik',
      author: 'Eiichiro Oda',
      description: 'Perjalanan Luffy menjadi raja bajak laut.',
      imageUrl:
          'https://m.media-amazon.com/images/I/91u12-n2p6L._AC_UF1000,1000_QL80_.jpg',
      isFavorite: true),
  Book(
      title: 'Laskar Pelangi',
      category: 'Novel',
      author: 'Andrea Hirata',
      description: 'Kisah inspiratif anak-anak di Belitong.',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/id/8/8e/Laskar_pelangi_sampul.jpg'),
  Book(
      title: 'Buku Sakti Flutter',
      category: 'Edukasi',
      author: 'Dev Eliza',
      description: 'Panduan lengkap membuat aplikasi mobile modern.',
      imageUrl:
          'https://miro.medium.com/v2/resize:fit:1400/1*5-aoK8IBmXve5whBQM90GA.png'),
  Book(
      title: 'Bumi Manusia',
      category: 'Novel',
      author: 'Pramoedya Ananta Toer',
      description:
          'Kisah cinta Minke dan Annelies di masa kolonial Belanda, serta perjuangan melawan penindasan.',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/id/2/25/Bumi_Manusia.jpg'),
  Book(
      title: 'Naruto Vol. 1',
      category: 'Komik',
      author: 'Masashi Kishimoto',
      description:
          'Perjalanan awal Naruto Uzumaki yang bercita-cita menjadi seorang Hokage.',
      imageUrl:
          'https://m.media-amazon.com/images/I/912xRdpNEaL._AC_UF1000,1000_QL80_.jpg',
      isFavorite: true),
  Book(
      title: 'Clean Code',
      category: 'Informatika',
      author: 'Robert C. Martin',
      description:
          'Panduan praktis rekayasa perangkat lunak untuk menulis kode yang bersih, mudah dibaca, dan dikelola.',
      imageUrl:
          'https://m.media-amazon.com/images/I/41xShlnTZTL._SX376_BO1,204,203,200_.jpg'),
  Book(
      title: 'Steve Jobs',
      category: 'Biografi',
      author: 'Walter Isaacson',
      description:
          'Kisah hidup dan perjalanan karier pendiri Apple yang revolusioner.',
      imageUrl:
          'https://m.media-amazon.com/images/I/81VStYnDGrL._AC_UF1000,1000_QL80_.jpg'),
  Book(
      title: 'Atomic Habits',
      category: 'Edukasi',
      author: 'James Clear',
      description:
          'Cara mudah dan terbukti untuk membentuk kebiasaan baik dan menghilangkan kebiasaan buruk.',
      imageUrl:
          'https://m.media-amazon.com/images/I/81bGKUa1e0L._AC_UF1000,1000_QL80_.jpg',
      isFavorite: true),
];

// ==========================================
// APP CONFIG
// ==========================================
class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LIbrary NA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.fjord,
          primary: AppColors.fjord,
          secondary: AppColors.sienna,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.bark,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

// ==========================================
// MAIN NAVIGATION (BOTTOM NAVBAR)
// ==========================================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const DashboardScreen(),
      const CategoryScreen(),
      const BookListScreen(
          searchQuery: '', categoryFilter: '', showFavoritesOnly: true),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xffd4b1e4),
        indicatorColor: AppColors.oat.withOpacity(0.3),
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: AppColors.bark),
              label: 'Beranda'),
          NavigationDestination(
              icon: Icon(Icons.category_outlined),
              selectedIcon: Icon(Icons.category, color: AppColors.bark),
              label: 'Kategori'),
          NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite, color: AppColors.bark),
              label: 'Favorit'),
        ],
      ),
    );
  }
}

// ==========================================
// SCREEN 1: DASHBOARD
// ==========================================
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    int totalBooks = libraryData.length;
    int favBooks = libraryData.where((b) => b.isFavorite).length;

    return Scaffold(
      appBar: AppBar(
          title: const Text('Library NA',
              style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildStatCard('Total Koleksi', '$totalBooks', Icons.menu_book,
                    AppColors.fjord),
                const SizedBox(width: 15),
                _buildStatCard('Buku Favorit', '$favBooks', Icons.star_rounded,
                    AppColors.sienna),
              ],
            ),
            const SizedBox(height: 30),
            const Text('Cari Literatur',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.bark)),
            const SizedBox(height: 12),
            SearchBar(
              hintText: 'Cari judul buku...',
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              hintStyle: const WidgetStatePropertyAll(
                  TextStyle(color: Color(0xff3f0259))),
              textStyle: const WidgetStatePropertyAll(TextStyle(
                  color: Color(0xdd7c07b2), fontWeight: FontWeight.w500)),
              leading: const Icon(Icons.search, color: AppColors.silt),
              elevation: const WidgetStatePropertyAll(1),
              onSubmitted: (value) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BookListScreen(
                            searchQuery: value,
                            categoryFilter: ''))).then((_) => setState(() {}));
              },
            ),
            const SizedBox(height: 30),
            const Text('Kategori Terpopuler',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.bark)),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildQuickCat(
                    context, 'Novel', Icons.auto_stories, AppColors.silt),
                _buildQuickCat(
                    context, 'Komik', Icons.palette, AppColors.sienna),
                _buildQuickCat(
                    context, 'Edukasi', Icons.school, AppColors.fjord),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.bark,
        foregroundColor: const Color(0xffffffff),
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AddBookScreen()))
              .then((_) => setState(() {}));
        },
      ),
    );
  }

  Widget _buildStatCard(
      String title, String count, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5))
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(height: 8),
            Text(count,
                style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            Text(title,
                style: const TextStyle(color: Color(0xb3ffffff), fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCat(
      BuildContext context, String label, IconData icon, Color color) {
    return GestureDetector(
      onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      BookListScreen(searchQuery: '', categoryFilter: label)))
          .then((_) => setState(() {})),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.oat.withOpacity(0.5)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: AppColors.bark)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 2: KATEGORI
// ==========================================
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ['Novel', 'Komik', 'Edukasi', 'Informatika', 'Biografi'];
    return Scaffold(
      appBar: AppBar(title: const Text('KATEGORI BUKU')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        itemBuilder: (context, i) => Card(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppColors.oat, width: 0.5)),
          child: ListTile(
            title: Text(categories[i],
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: AppColors.bark)),
            trailing: const Icon(Icons.chevron_right, color: AppColors.silt),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (c) => BookListScreen(
                        searchQuery: '', categoryFilter: categories[i]))),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 3: DAFTAR BUKU / FAVORIT
// ==========================================
class BookListScreen extends StatefulWidget {
  final String searchQuery;
  final String categoryFilter;
  final bool showFavoritesOnly;
  const BookListScreen(
      {super.key,
      required this.searchQuery,
      required this.categoryFilter,
      this.showFavoritesOnly = false});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  @override
  Widget build(BuildContext context) {
    List<Book> filtered = libraryData.where((b) {
      bool matchesSearch =
          b.title.toLowerCase().contains(widget.searchQuery.toLowerCase());
      bool matchesCat =
          widget.categoryFilter.isEmpty || b.category == widget.categoryFilter;
      bool matchesFav = !widget.showFavoritesOnly || b.isFavorite;
      return matchesSearch && matchesCat && matchesFav;
    }).toList();

    return Scaffold(
      appBar: AppBar(
          title: Text(
              widget.showFavoritesOnly ? 'BUKU FAVORIT' : 'HASIL PENCARIAN')),
      body: filtered.isEmpty
          ? const Center(child: Text('Data tidak ditemukan.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final b = filtered[i];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        b.imageUrl,
                        width: 50,
                        height: 70,
                        fit: BoxFit.cover,
                        // Jika gambar gagal diload, akan memakai warna AppColors.oat
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 50,
                          height: 70,
                          color: AppColors.oat,
                          child: const Icon(Icons.broken_image,
                              color: Colors.white),
                        ),
                      ),
                    ),
                    title: Text(b.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    subtitle: Text(b.author,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: Icon(
                        b.isFavorite ? Icons.star : Icons.star_border,
                        color: AppColors.sienna),
                    onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (c) => BookDetailScreen(book: b)))
                        .then((_) => setState(() {})),
                  ),
                );
              },
            ),
    );
  }
}

// ==========================================
// SCREEN 4: TAMBAH BUKU
// ==========================================
class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _imageCtrl = TextEditingController();
  String _selectedCat = 'Novel';

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    _descCtrl.dispose();
    _imageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('INPUT BUKU')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                    labelText: 'Judul Buku',
                    prefixIcon: Icon(Icons.book, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _authorCtrl,
                decoration: const InputDecoration(
                    labelText: 'Penulis',
                    prefixIcon: Icon(Icons.person, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _selectedCat,
                items: ['Novel', 'Komik', 'Edukasi', 'Informatika', 'Biografi']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedCat = v!),
                decoration: const InputDecoration(
                    labelText: 'Kategori',
                    prefixIcon: Icon(Icons.category, color: AppColors.fjord)),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _imageCtrl,
                decoration: const InputDecoration(
                    labelText: 'URL Gambar Sampul',
                    hintText: 'https://...',
                    prefixIcon: Icon(Icons.image, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Sinopsis',
                    prefixIcon:
                        Icon(Icons.description, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.bark,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(15)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      libraryData.add(Book(
                          title: _titleCtrl.text,
                          category: _selectedCat,
                          author: _authorCtrl.text,
                          imageUrl: _imageCtrl.text,
                          description: _descCtrl.text));
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('SIMPAN BUKU'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 5: EDIT BUKU
// ==========================================
class EditBookScreen extends StatefulWidget {
  final Book book;
  const EditBookScreen({super.key, required this.book});

  @override
  State<EditBookScreen> createState() => _EditBookScreenState();
}

class _EditBookScreenState extends State<EditBookScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _authorCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _imageCtrl;
  late String _selectedCat;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.book.title);
    _authorCtrl = TextEditingController(text: widget.book.author);
    _descCtrl = TextEditingController(text: widget.book.description);
    _imageCtrl = TextEditingController(text: widget.book.imageUrl);
    _selectedCat =
        widget.book.category == 'Sains' ? 'Informatika' : widget.book.category;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    _descCtrl.dispose();
    _imageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EDIT BUKU')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                    labelText: 'Judul Buku',
                    prefixIcon: Icon(Icons.book, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _authorCtrl,
                decoration: const InputDecoration(
                    labelText: 'Penulis',
                    prefixIcon: Icon(Icons.person, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _selectedCat,
                items: ['Novel', 'Komik', 'Edukasi', 'Informatika', 'Biografi']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedCat = v!),
                decoration: const InputDecoration(
                    labelText: 'Kategori',
                    prefixIcon: Icon(Icons.category, color: AppColors.fjord)),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _imageCtrl,
                decoration: const InputDecoration(
                    labelText: 'URL Gambar Sampul',
                    prefixIcon: Icon(Icons.image, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Sinopsis',
                    prefixIcon:
                        Icon(Icons.description, color: AppColors.fjord)),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.bark,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(15)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      widget.book.title = _titleCtrl.text;
                      widget.book.author = _authorCtrl.text;
                      widget.book.category = _selectedCat;
                      widget.book.imageUrl = _imageCtrl.text;
                      widget.book.description = _descCtrl.text;

                      Navigator.pop(context);
                    }
                  },
                  child: const Text('SIMPAN PERUBAHAN'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 6: DETAIL BUKU
// ==========================================
class BookDetailScreen extends StatefulWidget {
  final Book book;
  const BookDetailScreen({super.key, required this.book});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (contextDialog) => AlertDialog(
        title: const Text('Hapus Buku?'),
        content: Text(
            'Yakin ingin menghapus buku "${widget.book.title}" dari perpustakaan?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextDialog),
            child:
                const Text('Batal', style: TextStyle(color: AppColors.fjord)),
          ),
          TextButton(
            onPressed: () {
              libraryData.remove(widget.book);
              Navigator.pop(contextDialog);
              Navigator.pop(context);
            },
            // Menggunakan warna AppColors.sienna (Merah Bata) untuk tombol Hapus
            child: const Text('Hapus',
                style: TextStyle(
                    color: AppColors.sienna, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DETAIL'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Buku',
            onPressed: () {
              Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              EditBookScreen(book: widget.book)))
                  .then((_) => setState(() {}));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Hapus Buku',
            onPressed: _confirmDelete,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                // Warna background fallback saat gambar belum termuat penuh
                color: AppColors.fjord,
                image: DecorationImage(
                  image: NetworkImage(widget.book.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(widget.book.title,
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.bark)),
                      ),
                      IconButton(
                        icon: Icon(
                            widget.book.isFavorite
                                ? Icons.star
                                : Icons.star_border,
                            color: AppColors.sienna,
                            size: 30),
                        onPressed: () => setState(() =>
                            widget.book.isFavorite = !widget.book.isFavorite),
                      )
                    ],
                  ),
                  Text('Oleh: ${widget.book.author}',
                      style: const TextStyle(
                          fontStyle: FontStyle.italic, color: AppColors.silt)),
                  const Divider(height: 30),
                  const Text('Kategori:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(widget.book.category,
                      style: const TextStyle(color: AppColors.fjord)),
                  const SizedBox(height: 15),
                  const Text('Sinopsis:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(widget.book.description,
                      style: const TextStyle(height: 1.5)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
