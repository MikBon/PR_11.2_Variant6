import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLService {

  late GraphQLClient client;

  GraphQLService() {

    final HttpLink httpLink =
    HttpLink('https://countries.trevorblades.com/graphql');

    client = GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    );
  }

  Future<QueryResult> getCountries() async {

    const query = r'''
    query {
      countries {
        code
        name
        capital
      }
    }
    ''';

    return await client.query(
      QueryOptions(document: gql(query)),
    );
  }
}