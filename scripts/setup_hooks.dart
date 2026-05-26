// ignore_for_file: avoid_print
import 'dart:io';

void main() {
  print('Configuring Git hooks...');

  final gitDir = Directory('.git');
  if (!gitDir.existsSync()) {
    print('❌ Error: .git directory not found. Please run "git init" first.');
    exit(1);
  }

  final hooksDir = Directory('.git/hooks');
  if (!hooksDir.existsSync()) {
    hooksDir.createSync(recursive: true);
  }

  final sourceFile = File('scripts/pre-push.sh');
  if (!sourceFile.existsSync()) {
    print('❌ Error: scripts/pre-push.sh not found.');
    exit(1);
  }

  final destFile = File('.git/hooks/pre-push');
  
  try {
    // Copy file
    sourceFile.copySync(destFile.path);
    print('✅ Copied pre-push hook to .git/hooks/pre-push');

    // Make executable on POSIX systems
    if (!Platform.isWindows) {
      final chmodResult = Process.runSync('chmod', ['+x', destFile.path]);
      if (chmodResult.exitCode != 0) {
        print('⚠️ Warning: Failed to set executable permissions on the hook file.');
      } else {
        print('✅ Set execute permissions (+x) on pre-push hook');
      }
    }
    
    print('🎉 Git hooks configured successfully!');
  } catch (e) {
    print('❌ Error configuring git hooks: $e');
    exit(1);
  }
}
