import {
  Injectable,
  NestInterceptor,
  ExecutionContext,
  CallHandler,
} from '@nestjs/common';
import { Observable } from 'rxjs';
import { tap } from 'rxjs/operators';
import { db } from '../../config/firebase.config';

@Injectable()
export class AuditLogInterceptor implements NestInterceptor {
  intercept(context: ExecutionContext, next: CallHandler): Observable<any> {
    const req = context.switchToHttp().getRequest();
    const method = req.method;

    // Only audit write operations (POST, PUT, PATCH, DELETE)
    const isWriteOp = ['POST', 'PUT', 'PATCH', 'DELETE'].includes(method);
    if (!isWriteOp) {
      return next.handle();
    }

    const url = req.url || '';
    const userId = req.headers['x-user-id'] || req.user?.uid || 'ANONYMOUS_USER';
    const role = req.headers['x-user-role'] || req.user?.role || 'patient';
    const ip = req.ip || req.headers['x-forwarded-for'] || '127.0.0.1';

    return next.handle().pipe(
      tap(() => {
        const logId = `LOG-${Date.now()}`;
        db()
          .collection('audit_logs')
          .doc(logId)
          .set({
            logId,
            userId,
            role,
            action: `${method} ${url}`,
            module: this.extractModuleName(url),
            ip,
            timestamp: new Date().toISOString(),
          })
          .catch((err) => console.error('AuditLogInterceptor Error:', err));
      }),
    );
  }

  private extractModuleName(url: string): string {
    if (url.includes('/patients')) return 'Patient Module';
    if (url.includes('/doctors')) return 'Doctor Module';
    if (url.includes('/hospitals')) return 'Hospital Module';
    if (url.includes('/laboratories')) return 'Lab Module';
    if (url.includes('/pharmacies')) return 'Pharmacy Module';
    if (url.includes('/ambulances')) return 'EMS Module';
    if (url.includes('/appointments')) return 'Appointment Module';
    if (url.includes('/ai')) return 'AI Gateway';
    if (url.includes('/admin')) return 'Admin Governance';
    return 'Core Backend';
  }
}
