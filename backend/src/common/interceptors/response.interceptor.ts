import {
  Injectable,
  NestInterceptor,
  ExecutionContext,
  CallHandler,
} from '@nestjs/common';
import { Observable } from 'rxjs';
import { map } from 'rxjs/operators';

export interface Response<T> {
  success: boolean;
  data: T;
  message: string;
  timestamp: string;
  requestId: string;
}

@Injectable()
export class ResponseInterceptor<T> implements NestInterceptor<T, Response<T>> {
  intercept(context: ExecutionContext, next: CallHandler): Observable<Response<T>> {
    const req = context.switchToHttp().getRequest();
    const requestId = req.headers['x-request-id'] || `REQ-${Date.now()}`;

    return next.handle().pipe(
      map((data) => ({
        success: true,
        data: data || {},
        message: 'Operation executed successfully.',
        timestamp: new Date().toISOString(),
        requestId,
      })),
    );
  }
}
