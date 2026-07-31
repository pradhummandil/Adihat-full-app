import { Injectable } from '@nestjs/common';
import * as winston from 'winston';

@Injectable()
export class LoggerService {
  private logger: winston.Logger;

  constructor() {
    this.logger = winston.createLogger({
      level: 'info',
      format: winston.format.combine(
        winston.format.timestamp(),
        winston.format.json(),
      ),
      transports: [
        new winston.transports.Console({
          format: winston.format.combine(
            winston.format.colorize(),
            winston.format.simple(),
          ),
        }),
      ],
    });
  }

  info(message: string, context?: string) {
    this.logger.info(`[INFO] ${context ? `[${context}] ` : ''}${message}`);
  }

  warning(message: string, context?: string) {
    this.logger.warn(`[WARN] ${context ? `[${context}] ` : ''}${message}`);
  }

  error(message: string, trace?: string, context?: string) {
    this.logger.error(`[ERROR] ${context ? `[${context}] ` : ''}${message}`, { trace });
  }

  critical(message: string, trace?: string, context?: string) {
    this.logger.error(`[CRITICAL] ${context ? `[${context}] ` : ''}${message}`, { trace });
  }

  performance(label: string, durationMs: number) {
    this.logger.info(`[PERFORMANCE] ${label} completed in ${durationMs}ms`);
  }

  ai(promptModule: string, latencyMs: number) {
    this.logger.info(`[AI_GATEWAY] Module: ${promptModule} | Latency: ${latencyMs}ms`);
  }

  firestore(action: string, collection: string, durationMs: number) {
    this.logger.info(`[FIRESTORE] ${action} on ${collection} completed in ${durationMs}ms`);
  }
}
