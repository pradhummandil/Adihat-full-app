import * as admin from 'firebase-admin';

export function initializeFirebaseAdmin() {
  if (admin.apps.length === 0) {
    admin.initializeApp({
      credential: admin.credential.cert({
        projectId: process.env.FIREBASE_PROJECT_ID || 'adihat-enterprise',
        clientEmail: process.env.FIREBASE_CLIENT_EMAIL || 'firebase-adminsdk@adihat-enterprise.iam.gserviceaccount.com',
        privateKey: (process.env.FIREBASE_PRIVATE_KEY || '').replace(/\\n/g, '\n'),
      }),
    });
    console.log('[FIREBASE_ADMIN] Initialized Firebase Admin SDK for ADIHAT Ecosystem');
  }
  return admin;
}

export const db = () => admin.firestore();
export const auth = () => admin.auth();
