// 🚀 BLACK GYM - PUNTO DE ENTRADA DE LA APLICACIÓN
// Inicializa servicios y ejecuta la app

import 'package:flutter/material.dart';

import 'app.dart';
import 'core/storage/cache_manager.dart';
import 'core/storage/local_storage.dart';
import 'core/storage/secure_storage.dart';
import 'core/utils/logger.dart';

/// 🎯 Punto de entrada principal de la aplicación
void main() async {
  // 1. Inicializar servicios de la app
  await AppInitializer.initialize();
  
  // 2. Inicializar Storage Services
  AppLogger.i('📦 Inicializando Storage Services...');
  try {
    await SecureStorage().init();
    AppLogger.d('✅ SecureStorage inicializado');
    
    await LocalStorage().init();
    AppLogger.d('✅ LocalStorage inicializado');
    
    await CacheManager().init();
    AppLogger.d('✅ CacheManager inicializado');
    
    AppLogger.i('✅ Todos los Storage Services inicializados correctamente');
  } catch (e, stackTrace) {
    AppLogger.e('❌ Error inicializando Storage Services', e, stackTrace);
  }
  
  // 3. Ejecutar la aplicación
  AppLogger.i('🎉 Iniciando Black Gym App...');
  runApp(const BlackGymApp());
}

