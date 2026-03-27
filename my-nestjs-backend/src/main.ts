import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // 1. Enable CORS for Flutter Web (Chrome)
  // This allows the browser to bypass security blocks when calling localhost:3000
  app.enableCors({
    origin: '*', // Allows all origins, perfect for development
    methods: 'GET,HEAD,PUT,PATCH,POST,DELETE',
    credentials: true,
  });

  // 2. Add Global Validation
  // This ensures your CreateTodoDto rules are followed automatically
  app.useGlobalPipes(new ValidationPipe());

  // 3. Start the server
  await app.listen(3000);
  console.log(`Application is running on: ${await app.getUrl()}`);
}
bootstrap();