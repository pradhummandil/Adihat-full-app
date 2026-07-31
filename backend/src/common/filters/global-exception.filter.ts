import {
  ExceptionFilter,
  Catch,
  ArgumentsHost,
  HttpException,
  HttpStatus,
} from '@nestjs/common';
import { AppException } from '../errors/app.exception';
import { ErrorCode } from '../errors/error-codes.enum';

@Catch()
export class GlobalExceptionFilter implements ExceptionFilter {
  catch(exception: any, host: ArgumentsHost) {
    const ctx = host.switchToHttp();
    const response = ctx.getResponse();
    const request = ctx.getRequest();

    let status = HttpStatus.INTERNAL_SERVER_ERROR;
    let errorCode: string = ErrorCode.INTERNAL_SERVER_ERROR;
    let message = 'Internal Server Error';

    if (exception instanceof AppException) {
      status = exception.getStatus();
      errorCode = exception.errorCode;
      message = exception.message;
    } else if (exception instanceof HttpException) {
      status = exception.getStatus();
      message = exception.message;
      errorCode = status === 400 ? ErrorCode.VALIDATION_FAILED : `ERR_${status}`;
    } else if (exception?.code && typeof exception.code === 'string' && exception.code.startsWith('auth/')) {
      // Firebase Admin Auth Exception Mapping
      status = HttpStatus.UNAUTHORIZED;
      errorCode = ErrorCode.AUTH_INVALID_TOKEN;
      message = exception.message || 'Firebase Authentication Failed';
    }

    const requestId = request.headers['x-request-id'] || `REQ-${Date.now()}`;

    response.status(status).json({
      success: false,
      message,
      errorCode,
      timestamp: new Date().toISOString(),
      requestId,
    });
  }
}
