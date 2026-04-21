import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class DetailScreen extends StatelessWidget {
  final WeatherModel weather;

  const DetailScreen({super.key, required this.weather});

  IconData _getWeatherIcon(String iconCode) {
    if (iconCode.startsWith('01')) return Icons.wb_sunny;
    if (iconCode.startsWith('02') || iconCode.startsWith('03')) return Icons.cloud;
    if (iconCode.startsWith('04')) return Icons.cloud_queue;
    if (iconCode.startsWith('09') || iconCode.startsWith('10')) return Icons.grain;
    if (iconCode.startsWith('11')) return Icons.thunderstorm;
    if (iconCode.startsWith('13')) return Icons.ac_unit;
    if (iconCode.startsWith('50')) return Icons.water_drop_outlined;
    return Icons.wb_sunny;
  }

  List<Color> _getGradientColors(String iconCode) {
    if (iconCode.startsWith('01')) {
      return [const Color(0xFFFF7043), const Color(0xFFFFAB40)];
    }
    if (iconCode.startsWith('02') || iconCode.startsWith('03')) {
      return [const Color(0xFF5C6BC0), const Color(0xFF7986CB)];
    }
    if (iconCode.startsWith('04')) {
      return [const Color(0xFF546E7A), const Color(0xFF78909C)];
    }
    if (iconCode.startsWith('09') || iconCode.startsWith('10')) {
      return [const Color(0xFF1565C0), const Color(0xFF42A5F5)];
    }
    if (iconCode.startsWith('11')) {
      return [const Color(0xFF4A148C), const Color(0xFF7E57C2)];
    }
    if (iconCode.startsWith('13')) {
      return [const Color(0xFF0277BD), const Color(0xFF80DEEA)];
    }
    if (iconCode.startsWith('50')) {
      return [const Color(0xFF607D8B), const Color(0xFF90A4AE)];
    }
    return [const Color(0xFF4A90D9), const Color(0xFF7BB8F0)];
  }

  @override
  Widget build(BuildContext context) {
    final gradColors = _getGradientColors(weather.iconCode);
    final icon = _getWeatherIcon(weather.iconCode);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradColors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      _buildMainInfo(icon),
                      const SizedBox(height: 30),
                      _buildDetailGrid(),
                      const SizedBox(height: 20),
                      _buildExtraInfo(),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
            ),
          ),
          Expanded(
            child: Text(
              '${weather.cityName}, ${weather.countryCode}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildMainInfo(IconData icon) {
    return Column(
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 60, color: Colors.white),
        ),
        const SizedBox(height: 16),
        Text(
          '${weather.temperature.toStringAsFixed(1)}°C',
          style: const TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w200,
            color: Colors.white,
          ),
        ),
        Text(
          weather.description.toUpperCase(),
          style: TextStyle(
            fontSize: 14,
            letterSpacing: 2,
            color: Colors.white.withOpacity(0.85),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Cảm giác: ${weather.feelsLike.toStringAsFixed(1)}°C',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.75),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Min: ${weather.tempMin.toStringAsFixed(1)}°C  •  Max: ${weather.tempMax.toStringAsFixed(1)}°C',
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailGrid() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.2,
        children: [
          _buildGridItem(Icons.water_drop_outlined, 'Độ ẩm', '${weather.humidity}%'),
          _buildGridItem(Icons.air, 'Gió', '${weather.windSpeed.toStringAsFixed(1)} m/s'),
          _buildGridItem(Icons.compress, 'Áp suất', '${weather.pressure} hPa'),
          _buildGridItem(Icons.visibility_outlined, 'Tầm nhìn', '${(weather.visibility / 1000).toStringAsFixed(1)} km'),
        ],
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExtraInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Thông tin thêm',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildInfoRow(Icons.cloud_outlined, 'Mây che phủ', '${weather.clouds}%'),
          const Divider(color: Colors.white24, height: 20),
          _buildInfoRow(
            Icons.thermostat,
            'Nhiệt độ cảm nhận',
            '${weather.feelsLike.toStringAsFixed(1)}°C',
          ),
          const Divider(color: Colors.white24, height: 20),
          _buildInfoRow(
            Icons.flag_outlined,
            'Quốc gia',
            weather.countryCode,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.white70),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
