// STANDALONE-SHIM: Network storage removed.
enum NetworkStorageError { unknown, timeout, unreachable, authentication, permission, missingShare }
NetworkStorageError classifyNetworkStorageError(Object error) => NetworkStorageError.unknown;
