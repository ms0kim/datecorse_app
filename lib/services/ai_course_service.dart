import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/models/course_request.dart';
import '../core/constants/api_keys.dart';

/// OpenAI GPT-4o를 활용한 AI 코스 생성 서비스
class AICourseService {
  static const String _baseUrl = 'https://api.openai.com/v1/chat/completions';
  static const String _model = 'gpt-4o';

  final http.Client _client;

  AICourseService({http.Client? client}) : _client = client ?? http.Client();

  /// 코스 생성 요청
  Future<CourseResponse> generateCourse(CourseRequest request) async {
    final systemPrompt = _buildSystemPrompt();
    final userPrompt = _buildUserPrompt(request);

    final response = await _client.post(
      Uri.parse(_baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${ApiKeys.openAiApiKey}',
      },
      body: jsonEncode({
        'model': _model,
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          {'role': 'user', 'content': userPrompt},
        ],
        'tools': [_courseGenerationTool],
        'tool_choice': {
          'type': 'function',
          'function': {'name': 'generate_date_course'},
        },
        'temperature': 0.7,
      }),
    );

    if (response.statusCode != 200) {
      throw AICourseException(
        'Failed to generate course: ${response.statusCode}',
        response.body,
      );
    }

    return _parseResponse(response.body);
  }

  String _buildSystemPrompt() {
    return '''
당신은 한국의 데이트/모임 코스를 추천하는 전문가입니다.
사용자의 요구사항에 맞춰 최적의 장소와 동선을 추천해야 합니다.

핵심 원칙:
1. 실제 존재하는 장소만 추천하세요.
2. 장소 간 이동 거리와 시간을 고려하여 효율적인 동선을 구성하세요.
3. 예상 비용은 현실적인 범위 내에서 추정하세요.
4. 각 장소의 정확한 위경도 좌표를 제공하세요.
5. 이동 경로의 polyline 좌표를 제공하세요 (도보 또는 대중교통 기준).
''';
  }

  String _buildUserPrompt(CourseRequest request) {
    final companionText = _getCompanionText(request.companionType);
    final preferencesText = request.preferences.isNotEmpty
        ? '선호사항: ${request.preferences.join(', ')}'
        : '';
    final excludeText = request.excludeTypes.isNotEmpty
        ? '제외사항: ${request.excludeTypes.join(', ')}'
        : '';
    final budgetText = request.budgetPerPerson != null
        ? '1인당 예산: ${request.budgetPerPerson}원'
        : '';

    return '''
다음 조건에 맞는 데이트/모임 코스를 추천해주세요:

지역: ${request.region}
시작 시간: ${request.startTime.toIso8601String()}
총 소요 시간: ${request.durationHours}시간
인원: ${request.numberOfPeople}명
동행인 관계: $companionText
$preferencesText
$excludeText
$budgetText
${request.specialRequests ?? ''}

각 장소의 정확한 위경도와 장소 간 이동 경로(polyline)를 포함해서 추천해주세요.
''';
  }

  String _getCompanionText(CompanionType type) {
    switch (type) {
      case CompanionType.lover:
        return '연인';
      case CompanionType.friend:
        return '친구';
      case CompanionType.family:
        return '가족';
      case CompanionType.colleague:
        return '직장동료';
      case CompanionType.solo:
        return '혼자';
    }
  }

  /// OpenAI Function Calling 도구 정의
  Map<String, dynamic> get _courseGenerationTool => {
    'type': 'function',
    'function': {
      'name': 'generate_date_course',
      'description': '데이트/모임 코스를 생성합니다. 장소 목록과 이동 경로를 포함합니다.',
      'parameters': {
        'type': 'object',
        'properties': {
          'title': {
            'type': 'string',
            'description': '코스 제목 (예: "홍대 감성 데이트 코스")',
          },
          'summary': {
            'type': 'string',
            'description': '코스에 대한 간단한 설명',
          },
          'places': {
            'type': 'array',
            'description': '추천 장소 목록 (방문 순서대로)',
            'items': {
              'type': 'object',
              'properties': {
                'name': {
                  'type': 'string',
                  'description': '장소 이름',
                },
                'lat': {
                  'type': 'number',
                  'description': '위도 (latitude)',
                },
                'lng': {
                  'type': 'number',
                  'description': '경도 (longitude)',
                },
                'type': {
                  'type': 'string',
                  'enum': ['food', 'cafe', 'activity', 'shopping', 'entertainment'],
                  'description': '장소 유형',
                },
                'estimatedCost': {
                  'type': 'integer',
                  'description': '1인당 예상 비용 (원)',
                },
                'durationMinutes': {
                  'type': 'integer',
                  'description': '예상 체류 시간 (분)',
                },
                'description': {
                  'type': 'string',
                  'description': '장소 설명 및 추천 이유',
                },
                'address': {
                  'type': 'string',
                  'description': '주소',
                },
              },
              'required': ['name', 'lat', 'lng', 'type', 'estimatedCost', 'durationMinutes', 'description'],
            },
          },
          'routes': {
            'type': 'array',
            'description': '장소 간 이동 경로 정보',
            'items': {
              'type': 'object',
              'properties': {
                'fromIndex': {
                  'type': 'integer',
                  'description': '출발 장소 인덱스 (places 배열 기준)',
                },
                'toIndex': {
                  'type': 'integer',
                  'description': '도착 장소 인덱스 (places 배열 기준)',
                },
                'distanceMeters': {
                  'type': 'integer',
                  'description': '이동 거리 (미터)',
                },
                'durationMinutes': {
                  'type': 'integer',
                  'description': '이동 시간 (분)',
                },
                'polyline': {
                  'type': 'array',
                  'description': '경로 좌표 배열 [[lat, lng], ...]',
                  'items': {
                    'type': 'array',
                    'items': {'type': 'number'},
                    'minItems': 2,
                    'maxItems': 2,
                  },
                },
              },
              'required': ['fromIndex', 'toIndex', 'distanceMeters', 'durationMinutes', 'polyline'],
            },
          },
        },
        'required': ['title', 'summary', 'places', 'routes'],
      },
    },
  };

  CourseResponse _parseResponse(String responseBody) {
    final json = jsonDecode(responseBody) as Map<String, dynamic>;
    final choices = json['choices'] as List;

    if (choices.isEmpty) {
      throw AICourseException('No response from AI', responseBody);
    }

    final message = choices[0]['message'] as Map<String, dynamic>;
    final toolCalls = message['tool_calls'] as List?;

    if (toolCalls == null || toolCalls.isEmpty) {
      throw AICourseException('No tool calls in response', responseBody);
    }

    final functionCall = toolCalls[0]['function'] as Map<String, dynamic>;
    final arguments = jsonDecode(functionCall['arguments'] as String);

    return CourseResponse.fromJson(arguments);
  }
}

class AICourseException implements Exception {
  final String message;
  final String? details;

  AICourseException(this.message, [this.details]);

  @override
  String toString() => 'AICourseException: $message${details != null ? '\n$details' : ''}';
}
