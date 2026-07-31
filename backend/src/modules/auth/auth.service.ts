import { Injectable, UnauthorizedException } from '@nestjs/common';
import { auth } from '../../config/firebase.config';

@Injectable()
export class AuthService {
  async verifyFirebaseToken(idToken: string) {
    try {
      const decodedToken = await auth().verifyIdToken(idToken);
      const role = decodedToken.role || 'patient';
      const patientId = decodedToken.patientId || 'PADHE35100';

      return {
        uid: decodedToken.uid,
        email: decodedToken.email || '',
        role,
        patientId,
        doctorId: decodedToken.doctorId || '',
        hospitalId: decodedToken.hospitalId || '',
        authTime: new Date(decodedToken.auth_time * 1000).toISOString(),
      };
    } catch (error) {
      throw new UnauthorizedException('Invalid or expired Firebase ID Token.');
    }
  }
}
