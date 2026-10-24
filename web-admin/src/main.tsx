import React from 'react';
import {createRoot} from 'react-dom/client';
import {QueryClient, QueryClientProvider} from '@tanstack/react-query';
import {App} from './app/App';
import './i18n';
import './style.css';

const element = document.getElementById('root');
if (!element) throw new Error('Missing application root');

const queryClient = new QueryClient();
createRoot(element).render(
  <React.StrictMode>
    <QueryClientProvider client={queryClient}>
      <App />
    </QueryClientProvider>
  </React.StrictMode>,
);
