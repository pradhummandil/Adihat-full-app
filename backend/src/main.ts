import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { initializeFirebaseAdmin } from './config/firebase.config';
import { GlobalExceptionFilter } from './common/filters/global-exception.filter';
import { ResponseInterceptor } from './common/interceptors/response.interceptor';
import { AuditLogInterceptor } from './common/interceptors/audit-log.interceptor';
import { RateLimiterGuard } from './common/guards/rate-limiter.guard';
import helmet from 'helmet';

async function bootstrap() {
  initializeFirebaseAdmin();

  const app = await NestFactory.create(AppModule);

  // Security Middleware & Production Hardening
  app.use(helmet({
    contentSecurityPolicy: false, // Compatibility for Swagger UI docs
    crossOriginEmbedderPolicy: false,
  }));

  // Request ID Injection Middleware
  app.use((req: any, res: any, next: any) => {
    const requestId = req.headers['x-request-id'] || `REQ-${Date.now()}-${Math.floor(Math.random() * 1000)}`;
    req.headers['x-request-id'] = requestId;
    res.setHeader('x-request-id', requestId);
    res.setHeader('X-Content-Type-Options', 'nosniff');
    res.setHeader('X-Frame-Options', 'DENY');
    res.setHeader('X-XSS-Protection', '1; mode=block');
    next();
  });

  app.setGlobalPrefix('api/v1');
  app.useGlobalPipes(new ValidationPipe({ transform: true, whitelist: true }));
  app.useGlobalFilters(new GlobalExceptionFilter());
  app.useGlobalInterceptors(new ResponseInterceptor(), new AuditLogInterceptor());
  app.useGlobalGuards(new RateLimiterGuard());
  
  app.enableCors({
    origin: '*',
    methods: 'GET,HEAD,PUT,PATCH,POST,DELETE,OPTIONS',
    allowedHeaders: 'Content-Type, Accept, Authorization, x-request-id, x-user-id, x-user-role',
  });

  const config = new DocumentBuilder()
    .setTitle('ADIHAT Enterprise Healthcare REST API Gateway')
    .setDescription('Centralized enterprise API gateway for Patient, Doctor, Hospital, Lab, Pharmacy, EMS, and Admin platforms.')
    .setVersion('1.1.0')
    .addBearerAuth()
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('docs', app, document);

  const port = process.env.PORT || 3000;
  await app.listen(port);
  console.log(`[ADIHAT_BACKEND] Hardened Production Backend listening on http://localhost:${port}/api/v1`);
  console.log(`[ADIHAT_SWAGGER] Swagger documentation available at http://localhost:${port}/docs`);
}

bootstrap();
