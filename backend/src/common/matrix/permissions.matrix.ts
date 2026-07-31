import { Role } from '../enums/roles.enum';

export const PERMISSION_MATRIX: Record<string, Role[]> = {
  'patient:read': [Role.PATIENT, Role.DOCTOR, Role.HOSPITAL_STAFF, Role.SUPER_ADMIN],
  'patient:write': [Role.PATIENT, Role.SUPER_ADMIN],
  'doctor:read': [Role.PATIENT, Role.DOCTOR, Role.SUPER_ADMIN],
  'doctor:consultation': [Role.DOCTOR, Role.SUPER_ADMIN],
  'hospital:admissions': [Role.HOSPITAL_ADMIN, Role.HOSPITAL_STAFF, Role.SUPER_ADMIN],
  'lab:reports': [Role.LAB_ADMIN, Role.LAB_STAFF, Role.DOCTOR, Role.SUPER_ADMIN],
  'pharmacy:dispense': [Role.PHARMACIST, Role.SUPER_ADMIN],
  'emergency:dispatch': [Role.DISPATCHER, Role.AMBULANCE_DRIVER, Role.SUPER_ADMIN],
  'admin:governance': [Role.SUPER_ADMIN],
};

export function hasPermission(role: string, permissionKey: string): boolean {
  if (role === Role.SUPER_ADMIN) return true;
  const allowedRoles = PERMISSION_MATRIX[permissionKey] || [];
  return allowedRoles.includes(role as Role);
}
