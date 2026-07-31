import React, { createContext, useContext, useState } from 'react';

const AuthContext = createContext();

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState({
    name: 'Pradhum',
    fullName: 'Pradhum Sharma',
    patientId: 'PADHE35100',
    email: 'pradhum@adihat.health',
    phone: '+91 98765 43210',
    dob: '15 March 1996',
    age: 30,
    gender: 'Male',
    bloodGroup: 'O+',
    height: '178 cm',
    weight: '72 kg',
    allergies: ['Penicillin', 'Peanuts', 'Dust Mites'],
    chronicConditions: ['Mild Asthma', 'Seasonal Rhinitis'],
    insurance: {
      provider: 'ADIHAT Care Shield Gold',
      policyNo: 'ADH-9982-2026',
      coverage: '$500,000',
      validTill: '31 Dec 2026'
    },
    primaryDoctor: {
      name: 'Dr. Matteo Romano',
      specialty: 'Cardiologist',
      hospital: 'ADIHAT Central Hospital',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    emergencyContacts: [
      { name: 'Dr. Rajesh Sharma', relation: 'Father / Physician', phone: '+91 98111 22233' },
      { name: 'Ananya Sharma', relation: 'Spouse', phone: '+91 98222 33344' }
    ],
    role: 'PATIENT', // PATIENT | DOCTOR | ADMIN
    avatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&auto=format&fit=crop&q=80'
  });

  const [activeRole, setActiveRole] = useState('PATIENT');

  const switchRole = (newRole) => {
    setActiveRole(newRole);
  };

  return (
    <AuthContext.Provider value={{ user, activeRole, switchRole }}>
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => useContext(AuthContext);
