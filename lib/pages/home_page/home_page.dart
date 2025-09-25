import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weel_booking/style/colors.dart';



class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: _buildAppBar(),
        body: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            _buildStories(),
            const SizedBox(height: 24),
            _buildConciergeBanner(),
            const SizedBox(height: 24),
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildCategoryTabs(),
            _buildListingList(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black),
        onPressed: () {},
      ),
      title: SvgPicture.asset(
        'assets/logo/weel_logo.svg', // Убедитесь, что путь верный
        height: 32,
        // colorFilter: ColorFilter.mode(AppColors().mainColor, BlendMode.srcIn), // Если логотип нужно перекрасить
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors().yellowClub,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 0,
            ),
            child: const Text(
              'club',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStories() {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: index == 0
                    ? Border.all(color: AppColors().mainColor, width: 2)
                    : null,
              ),
              child: const CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=500'),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildConciergeBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [AppColors().gradientStart, AppColors().gradientEnd],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Консьерж-сервис',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(50),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(Icons.swap_vert, color: Colors.black),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha(50),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.black),
                  SizedBox(width: 8),
                  Text('Начать поиск', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return TabBar(
      isScrollable: true,
      indicatorColor: AppColors().mainColor,
      labelColor: Colors.black,
      unselectedLabelColor: Colors.grey.shade600,
      indicatorWeight: 3,
      indicatorPadding: const EdgeInsets.symmetric(horizontal: 8),
      labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
      tabs: const [
        Tab(text: 'Дачи', icon: Icon(Icons.home_outlined)),
        Tab(text: 'Коттеджи', icon: Icon(Icons.maps_home_work_outlined)),
        Tab(text: 'Отели', icon: Icon(Icons.bed_outlined)),
        Tab(text: 'Виллы', icon: Icon(Icons.beach_access_outlined)),
      ],
    );
  }

  Widget _buildListingList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) {
        return ListingItemCard(
          imageUrls: [
            'https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=500',
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=500',
            'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=500',
          ],
          isPopular: index < 3,
        );
      },
    );
  }
}

class ListingItemCard extends StatefulWidget {
  final List<String> imageUrls;
  final bool isPopular;

  const ListingItemCard({
    super.key,
    required this.imageUrls,
    this.isPopular = false,
  });

  @override
  State<ListingItemCard> createState() => _ListingItemCardState();
}

class _ListingItemCardState extends State<ListingItemCard> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageCarousel(),
          const SizedBox(height: 12),
          _buildInfo(),
        ],
      ),
    );
  }

  Widget _buildImageCarousel() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: SizedBox(
            height: 250,
            child: PageView.builder(
              onPageChanged: (value) {
                setState(() {
                  _currentPage = value;
                });
              },
              itemCount: widget.imageUrls.length,
              itemBuilder: (context, index) {
                return Image.network(
                  widget.imageUrls[index],
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
        ),
        if (widget.isPopular)
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(220),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Популярное',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        Positioned(
          bottom: 12,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.imageUrls.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 3.0),
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index ? Colors.white : Colors.white.withAlpha(150),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Горнолыжные курорты',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  const Text('5.0', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 4),
                  Icon(Icons.star, color: AppColors().yellowClub, size: 20),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: Colors.grey.shade700, size: 16),
              const SizedBox(width: 4),
              Text('Ташкент, Узбекистан', style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 4),
          Text('(1550) комментарии', style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
          const SizedBox(height: 8),
          const Text(
            '3 182 000 сум/ночь',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}