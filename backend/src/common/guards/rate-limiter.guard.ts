import {
  Injectable,
  CanActivate,
  ExecutionContext,
  HttpException,
  HttpStatus,
} from '@nestjs/common';

@Injectable()
export class RateLimiterGuard implements CanActivate {
  private requestCounts = new Map<string, { count: number; expiresAt: number }>();
  private readonly limit = 60; // Max 60 requests per minute
  private readonly windowMs = 60 * 1000; // 1 minute window

  canActivate(context: ExecutionContext): boolean {
    const request = context.switchToHttp().getRequest();
    const url = request.url || '';

    // Only protect /auth, /ai, /appointments
    const isProtected =
      url.includes('/auth') || url.includes('/ai') || url.includes('/appointments');
    if (!isProtected) {
      return true;
    }

    const ip = request.ip || request.headers['x-forwarded-for'] || '127.0.0.1';
    const now = Date.now();
    const record = this.requestCounts.get(ip);

    if (!record || now > record.expiresAt) {
      this.requestCounts.set(ip, { count: 1, expiresAt: now + this.windowMs });
      return true;
    }

    if (record.count >= this.limit) {
      throw new HttpException(
        'Rate limit exceeded. Too many requests to protected API endpoints.',
        HttpStatus.TOO_MANY_REQUESTS,
      );
    }

    record.count += 1;
    return true;
  }
}
