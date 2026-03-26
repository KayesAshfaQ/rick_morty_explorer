import 'package:fpdart/fpdart.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/api_client.dart';
import '../models/character_response.dart';

abstract class CharactersApiService {
  TaskEither<Failure, CharacterResponse> getCharacters({required int page});
}

class CharactersApiServiceImpl implements CharactersApiService {
  final ApiClient apiClient;

  CharactersApiServiceImpl({required this.apiClient});

  @override
  TaskEither<Failure, CharacterResponse> getCharacters({required int page}) {
    return apiClient
        .get(ApiConstants.characters, queryParameters: {'page': page})
        .flatMap(
          (response) => TaskEither.tryCatch(
            () async => CharacterResponse.fromJson(response.data),
            (error, stackTrace) =>
                ServerFailure('Failed to parse response: $error'),
          ),
        );
  }
}
