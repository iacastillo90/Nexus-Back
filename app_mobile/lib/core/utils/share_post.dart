import 'package:share_plus/share_plus.dart';

import '../config/app_config.dart';
import '../../features/feed/domain/entities/post_entity.dart';

/// Texto que se comparte de una publicación, con su enlace si la app
/// conoce su dominio público (PUBLIC_URL). El enlace abre la app en
/// teléfonos que la tienen y una página para descargarla en el resto.
String postShareText(PostEntity post) {
  final author = post.username == null ? 'Alguien' : '@${post.username}';
  final text = '$author en Nexus:\n\n${post.content}';
  final base = AppConfig.publicUrl.replaceAll(RegExp(r'/+$'), '');
  return base.isEmpty ? text : '$text\n\n$base/post/${post.id}';
}

Future<void> sharePost(PostEntity post) =>
    SharePlus.instance.share(ShareParams(text: postShareText(post)));
