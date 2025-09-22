import 'dotenv/config';
import { NestFactory } from '@nestjs/core';
import { Module, Controller, Get } from '@nestjs/common';

@Controller('health')
class HealthController {
  @Get()
  ping() { return { ok: true, env: process.env.NODE_ENV || 'dev' }; }
}

@Module({ controllers: [HealthController] })
class AppModule {}

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  app.enableCors();
  const port = process.env.API_PORT || 3001;
  await app.listen(port);
  console.log(`[api] up on http://localhost:${port}`);
}
bootstrap();
