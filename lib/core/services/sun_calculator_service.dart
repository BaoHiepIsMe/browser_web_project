import 'dart:math' as math;

/// Service tính toán thời gian mặt trời mọc/lặn
/// Sử dụng thuật toán sunrise/sunset calculator
class SunCalculatorService {
  static const double _radians = math.pi / 180.0;
  static const double _degrees = 180.0 / math.pi;

  /// Tính thời gian mặt trời mọc và lặn
  /// [latitude] - Vĩ độ (VN khoảng 8-23°N)
  /// [longitude] - Kinh độ (VN khoảng 102-110°E) 
  /// [date] - Ngày cần tính (mặc định là hôm nay)
  /// Returns Map với keys: 'sunrise' và 'sunset' (DateTime objects)
  static Map<String, DateTime> calculateSunTimes({
    required double latitude,
    required double longitude,
    DateTime? date,
  }) {
    final DateTime targetDate = date ?? DateTime.now();
    
    // Simplified algorithm for Vietnam region
    // Dùng thuật toán đơn giản hơn cho khu vực Việt Nam
    final int dayOfYear = targetDate.day + 
        (targetDate.month > 1 ? 31 : 0) +
        (targetDate.month > 2 ? 28 : 0) +
        (targetDate.month > 3 ? 31 : 0) +
        (targetDate.month > 4 ? 30 : 0) +
        (targetDate.month > 5 ? 31 : 0) +
        (targetDate.month > 6 ? 30 : 0) +
        (targetDate.month > 7 ? 31 : 0) +
        (targetDate.month > 8 ? 31 : 0) +
        (targetDate.month > 9 ? 30 : 0) +
        (targetDate.month > 10 ? 31 : 0) +
        (targetDate.month > 11 ? 30 : 0);
    
    // Tính equation of time
    final double b = 2 * math.pi * (dayOfYear - 81) / 365;
    final double e = 9.87 * math.sin(2 * b) - 7.53 * math.cos(b) - 1.5 * math.sin(b);
    
    // Solar declination
    final double decl = 23.45 * math.sin(2 * math.pi * (284 + dayOfYear) / 365) * _radians;
    
    // Hour angle
    final double latRad = latitude * _radians;
    final double hourAngle = math.acos(-math.tan(latRad) * math.tan(decl));
    
    // Sunrise and sunset times (in decimal hours)
    final double sunriseDecimal = 12 - hourAngle * _degrees / 15 - longitude / 15 - e / 60;
    final double sunsetDecimal = 12 + hourAngle * _degrees / 15 - longitude / 15 - e / 60;
    
    // Convert to local time (Vietnam is UTC+7)
    final double vietnamOffset = 7.0;
    final double localSunrise = sunriseDecimal + vietnamOffset;
    final double localSunset = sunsetDecimal + vietnamOffset;
    
    // Convert to DateTime
    final DateTime sunriseTime = DateTime(
      targetDate.year,
      targetDate.month, 
      targetDate.day,
      localSunrise.floor(),
      ((localSunrise - localSunrise.floor()) * 60).round(),
    );
    
    final DateTime sunsetTime = DateTime(
      targetDate.year,
      targetDate.month,
      targetDate.day, 
      localSunset.floor(),
      ((localSunset - localSunset.floor()) * 60).round(),
    );
    
    return {
      'sunrise': sunriseTime,
      'sunset': sunsetTime,
    };
  }

  /// Tính thời gian mặt trời mọc/lặn cho Việt Nam (tọa độ trung bình)
  /// Hanoi: 21.0285°N, 105.8542°E
  /// Ho Chi Minh: 10.8231°N, 106.6297°E  
  /// Đà Nẵng: 16.0471°N, 108.2068°E
  static Map<String, DateTime> calculateSunTimesVietnam({DateTime? date}) {
    // Sử dụng tọa độ trung tâm của Việt Nam (khu vực Đà Nẵng)
    return calculateSunTimes(
      latitude: 16.0471,
      longitude: 108.2068,
      date: date,
    );
  }

  /// Kiểm tra xem hiện tại có phải ban đêm không
  /// [sunTimes] - Kết quả từ calculateSunTimes
  /// [currentTime] - Thời gian hiện tại (mặc định là bây giờ)
  static bool isNightTime(Map<String, DateTime> sunTimes, {DateTime? currentTime}) {
    final DateTime now = currentTime ?? DateTime.now();
    final DateTime sunrise = sunTimes['sunrise']!;
    final DateTime sunset = sunTimes['sunset']!;
    
    // Nếu thời gian hiện tại nằm ngoài khoảng sunrise-sunset thì là ban đêm
    return now.isBefore(sunrise) || now.isAfter(sunset);
  }

  /// Kiểm tra xem hiện tại có phải ban ngày không
  static bool isDayTime(Map<String, DateTime> sunTimes, {DateTime? currentTime}) {
    return !isNightTime(sunTimes, currentTime: currentTime);
  }

  /// Tính số phút còn lại đến khi chuyển đổi tiếp theo (sáng->tối hoặc tối->sáng)
  static Duration timeUntilNextSwitch(Map<String, DateTime> sunTimes, {DateTime? currentTime}) {
    final DateTime now = currentTime ?? DateTime.now();
    final DateTime sunrise = sunTimes['sunrise']!;
    final DateTime sunset = sunTimes['sunset']!;
    
    if (isNightTime(sunTimes, currentTime: now)) {
      // Đang là ban đêm, tính thời gian đến sunrise
      if (now.isBefore(sunrise)) {
        return sunrise.difference(now);
      } else {
        // Đã qua sunset, tính đến sunrise ngày mai
        final Map<String, DateTime> tomorrowSunTimes = calculateSunTimesVietnam(
          date: now.add(const Duration(days: 1))
        );
        return tomorrowSunTimes['sunrise']!.difference(now);
      }
    } else {
      // Đang là ban ngày, tính thời gian đến sunset  
      return sunset.difference(now);
    }
  }
}