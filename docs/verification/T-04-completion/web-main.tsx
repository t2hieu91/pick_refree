import React from 'react';
import {createRoot} from 'react-dom/client';
import {QueryClient,QueryClientProvider} from '@tanstack/react-query';
import './style.css';
const root=document.getElementById('root');
if(root)createRoot(root).render(<QueryClientProvider client={new QueryClient()}><p className="font-bold">T04 compatibility</p></QueryClientProvider>);
